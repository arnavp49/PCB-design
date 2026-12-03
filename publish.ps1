param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Project
)

$ErrorActionPreference = 'Stop'

function Run-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) {
        throw "Git failed on '$($args[0])'. Read the error above."
    }
}

function Run-KiCad {
    & $script:KiCad @args
    if ($LASTEXITCODE -ne 0) {
        throw "KiCad export failed on '$($args -join ' ')'."
    }
}

$temporaryPath = $null
Push-Location -LiteralPath $PSScriptRoot
try {
    if ($Project -notmatch '^[A-Za-z0-9][A-Za-z0-9 ._-]*$' -or $Project -match '[ .]$') {
        throw 'Enter a project folder name, for example 01-ds18b20. Use quotes if it contains spaces.'
    }
    if (!(Get-Command git -ErrorAction SilentlyContinue)) {
        throw 'Git for Windows was not found. Open a new terminal after installing it.'
    }
    $repoRoot = Run-Git rev-parse --show-toplevel
    if ([IO.Path]::GetFullPath($repoRoot) -ne [IO.Path]::GetFullPath($PSScriptRoot)) {
        throw 'Put publish.cmd and publish.ps1 in the top folder of your cloned repository.'
    }
    $branch = Run-Git branch --show-current
    if (!$branch) {
        throw 'Open a Git branch before publishing.'
    }
    $null = Run-Git remote get-url origin
    $null = Run-Git var GIT_AUTHOR_IDENT
    $staged = @(Run-Git diff --cached --name-only --)
    if ($staged.Count -gt 0) {
        throw 'Git already has staged changes. Run git status and finish that commit first.'
    }

    $projectPath = Join-Path $repoRoot $Project
    $projectFolder = Get-Item -LiteralPath $projectPath
    if (!$projectFolder.PSIsContainer -or ($projectFolder.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'Use a regular project folder inside the repository.'
    }
    if (Test-Path -LiteralPath (Join-Path $projectPath '.git')) {
        throw 'This project is itself a Git repository. Copy the project files into a new folder without its .git directory.'
    }
    $boards = @(Get-ChildItem -LiteralPath $projectPath -File -Filter '*.kicad_pcb' |
        Where-Object { $_.Name -notlike '_autosave-*' })
    if ($boards.Count -ne 1) {
        throw 'Put one saved KiCad PCB in the project folder.'
    }
    $board = $boards[0]
    $schematic = Join-Path $projectPath ($board.BaseName + '.kicad_sch')
    $projectFile = Join-Path $projectPath ($board.BaseName + '.kicad_pro')
    foreach ($file in @($schematic, $projectFile)) {
        if (!(Test-Path -LiteralPath $file -PathType Leaf)) {
            throw "Missing $file. Save the PCB, schematic, and project file together with the same base name."
        }
    }

    $installedCli = Join-Path $env:ProgramFiles 'KiCad\10.0\bin\kicad-cli.exe'
    $cliCommand = Get-Command 'kicad-cli.exe' -ErrorAction SilentlyContinue
    if (Test-Path -LiteralPath $installedCli -PathType Leaf) {
        $script:KiCad = $installedCli
    } elseif ($cliCommand) {
        $script:KiCad = $cliCommand.Source
    } else {
        throw 'KiCad 10 was not found. Install it in the standard Windows folder or put kicad-cli.exe on PATH.'
    }

    $text = Get-Content -LiteralPath $board.FullName -Raw
    $layerTable = [regex]::Match($text, '(?ms)^[ \t]*\(layers[ \t]*\r?\n(?<table>.*?)^[ \t]*\)')
    $copper = @([regex]::Matches($layerTable.Groups['table'].Value, '(?m)^[ \t]*\(\d+\s+"(?<name>[^"]+\.Cu)"') |
        ForEach-Object { $_.Groups['name'].Value })
    if ($copper.Count -lt 2) {
        throw 'Could not read the copper layer list. Open and save the board in KiCad 10 and retry.'
    }

    $exports = Join-Path $projectPath 'exports'
    if (Test-Path -LiteralPath $exports) {
        $existing = Get-Item -LiteralPath $exports
        if (!$existing.PSIsContainer -or ($existing.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw 'The exports destination must be a regular folder.'
        }
    }

    $tempRoot = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
    $temporaryPath = Join-Path $tempRoot ('kicad-publish-' + [guid]::NewGuid().ToString('N'))
    $fabrication = Join-Path $temporaryPath 'fabrication'
    New-Item -ItemType Directory -Path $temporaryPath | Out-Null
    New-Item -ItemType Directory -Path $fabrication | Out-Null
    $layoutLayers = ($copper + @('F.Silkscreen', 'B.Silkscreen', 'Edge.Cuts')) -join ','
    $gerberLayers = ($copper + @('F.Mask', 'B.Mask', 'F.Paste', 'B.Paste', 'F.Silkscreen', 'B.Silkscreen', 'Edge.Cuts')) -join ','

    Write-Host "Exporting $Project in KiCad..."
    Run-KiCad sch export pdf -o (Join-Path $temporaryPath 'schematic.pdf') $schematic
    Run-KiCad pcb export pdf -o (Join-Path $temporaryPath 'pcb-layout.pdf') --layers $layoutLayers $board.FullName
    Run-KiCad sch export bom -o (Join-Path $temporaryPath 'bom.csv') $schematic
    Run-KiCad pcb export glb -o (Join-Path $temporaryPath 'model.glb') $board.FullName
    Run-KiCad pcb render -o (Join-Path $temporaryPath 'pcb-3d-render.png') --width 1440 --height 1000 $board.FullName
    Run-KiCad pcb export gerbers --layers $gerberLayers -o ($fabrication + '/') $board.FullName
    Run-KiCad pcb export drill --excellon-separate-th -o ($fabrication + '/') $board.FullName

    $fabricationFiles = @(Get-ChildItem -LiteralPath $fabrication -File)
    if (!(($fabricationFiles.Extension -contains '.drl') -or ($fabricationFiles.Count -gt 0 -and $text -notmatch '\(drill\s'))) {
        throw 'KiCad did not generate the expected drill file.'
    }
    $artifactNames = @('schematic.pdf', 'pcb-layout.pdf', 'bom.csv', 'model.glb', 'pcb-3d-render.png', 'gerbers.zip')
    Compress-Archive -LiteralPath $fabricationFiles.FullName -DestinationPath (Join-Path $temporaryPath 'gerbers.zip')
    foreach ($artifact in $artifactNames) {
        $artifactFile = Get-Item -LiteralPath (Join-Path $temporaryPath $artifact)
        if ($artifactFile.Length -eq 0) { throw "KiCad produced an empty $artifact." }
    }
    New-Item -ItemType Directory -Path $exports -Force | Out-Null
    foreach ($artifact in $artifactNames) {
        $destination = Join-Path $exports $artifact
        if (Test-Path -LiteralPath $destination) {
            $item = Get-Item -LiteralPath $destination
            if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "Use a regular file for $destination."
            }
        }
        Copy-Item -LiteralPath (Join-Path $temporaryPath $artifact) -Destination $destination -Force
    }

    $readme = Join-Path $projectPath 'README.md'
    if (!(Test-Path -LiteralPath $readme)) {
        @(
            "# $($board.BaseName)"
            ''
            '![3D preview of the board](exports/pcb-3d-render.png)'
            ''
            '- [Schematic PDF](exports/schematic.pdf)'
            '- [PCB layout PDF](exports/pcb-layout.pdf)'
            '- [Bill of materials](exports/bom.csv)'
            '- [3D model](exports/model.glb)'
            '- [Gerbers and drill files](exports/gerbers.zip)'
            ''
            'Add a short description, a build status, and one thing you learned here.'
        ) | Set-Content -LiteralPath $readme -Encoding UTF8
    }

    Run-Git add -- $Project .gitignore publish.cmd publish.ps1
    & git diff --cached --quiet
    if ($LASTEXITCODE -eq 1) {
        Run-Git diff --cached --stat
        Run-Git commit -m "Publish $Project"
    } elseif ($LASTEXITCODE -ne 0) {
        throw 'Git could not check the staged changes.'
    }

    & git push --set-upstream origin $branch
    if ($LASTEXITCODE -ne 0) {
        throw 'GitHub did not accept the push. Your local commit is saved. After resolving the error, run git push origin <branch> using your current branch name, shown by git branch --show-current.'
    }
    Write-Host "Published $Project."
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
} finally {
    if ($temporaryPath -and (Test-Path -LiteralPath $temporaryPath)) {
        $resolved = (Resolve-Path -LiteralPath $temporaryPath).Path
        if ([IO.Path]::GetDirectoryName($resolved) -eq $tempRoot.TrimEnd('\') -and
            [IO.Path]::GetFileName($resolved) -match '^kicad-publish-[0-9a-f]{32}$') {
            Remove-Item -LiteralPath $resolved -Recurse -Force
        }
    }
    Pop-Location
}

