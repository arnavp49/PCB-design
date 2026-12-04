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

function Get-ProjectAssets {
    param([string]$Folder)

    foreach ($item in Get-ChildItem -LiteralPath $Folder -Force) {
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            continue
        }
        if ($item.PSIsContainer) {
            if ($item.Name -notmatch '^(\.|_autosave-)|-backups$' -and
                $item.Name -notin @('exports', 'gerbers')) {
                Get-ProjectAssets -Folder $item.FullName
            }
            continue
        }
        if ($item.Name -notlike '_autosave-*' -and (
            $item.Extension -in @('.kicad_sch', '.kicad_sym', '.kicad_mod', '.kicad_dru',
                '.kicad_wks', '.step', '.stp', '.wrl') -or
            $item.Name -in @('fp-lib-table', 'sym-lib-table'))) {
            $item
        }
    }
}

$temporaryPath = $null
$callerPath = (Get-Location).Path
Push-Location -LiteralPath $PSScriptRoot
try {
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

    $isPath = $Project -match '[\\/]'
    if ($isPath) {
        $sourcePath = $Project
        if (![IO.Path]::IsPathRooted($sourcePath)) {
            $sourcePath = Join-Path $callerPath $sourcePath
        }
    } else {
        $sourcePath = Join-Path $repoRoot $Project
    }
    $projectFolder = Get-Item -LiteralPath $sourcePath
    if (!$projectFolder.PSIsContainer -or ($projectFolder.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'Use a regular folder containing your saved KiCad project.'
    }
    $Project = $projectFolder.Name
    if ($Project -notmatch '^[A-Za-z0-9][A-Za-z0-9 ._-]*$' -or $Project -match '[ .]$') {
        throw 'Use a project folder name made of letters, numbers, spaces, dots, underscores, or hyphens.'
    }
    $projectPath = [IO.Path]::GetFullPath((Join-Path $repoRoot $Project))
    $sourcePath = $projectFolder.FullName
    $boards = @(Get-ChildItem -LiteralPath $sourcePath -File -Filter '*.kicad_pcb' |
        Where-Object { $_.Name -notlike '_autosave-*' })
    if ($boards.Count -ne 1) {
        throw 'Put one saved KiCad PCB in the project folder.'
    }
    $board = $boards[0]
    $schematic = Join-Path $sourcePath ($board.BaseName + '.kicad_sch')
    $projectFile = Join-Path $sourcePath ($board.BaseName + '.kicad_pro')
    foreach ($file in @($schematic, $projectFile)) {
        if (!(Test-Path -LiteralPath $file -PathType Leaf)) {
            throw "Missing $file. Save the PCB, schematic, and project file together with the same base name."
        }
    }
    if (Test-Path -LiteralPath $projectPath) {
        $destinationFolder = Get-Item -LiteralPath $projectPath
        if (!$destinationFolder.PSIsContainer -or
            ($destinationFolder.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            (Test-Path -LiteralPath (Join-Path $projectPath '.git'))) {
            throw 'The destination must be a regular project folder in the portfolio repository.'
        }
    }
    if ($sourcePath -ne $projectPath) {
        if (Test-Path -LiteralPath $projectPath) {
            $existingBoards = @(Get-ChildItem -LiteralPath $projectPath -File -Filter '*.kicad_pcb' |
                Where-Object { $_.Name -notlike '_autosave-*' -and $_.Name -ne $board.Name })
            if ($existingBoards.Count) {
                throw "A different PCB already exists in '$Project'. Rename the source folder before publishing."
            }
        }
        $sourceRoot = $sourcePath.TrimEnd([char]92, [char]47) + [IO.Path]::DirectorySeparatorChar
        $assets = @($board, (Get-Item -LiteralPath $projectFile))
        $assets += @(Get-ProjectAssets -Folder $sourcePath)
        New-Item -ItemType Directory -Path $projectPath -Force | Out-Null
        foreach ($asset in $assets) {
            $relativePath = $asset.FullName.Substring($sourceRoot.Length)
            $destination = Join-Path $projectPath $relativePath
            $destinationParent = Split-Path -Parent $destination
            $parent = $destinationParent
            while ($parent -ne $projectPath) {
                if ((Test-Path -LiteralPath $parent) -and
                    ((Get-Item -LiteralPath $parent -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    throw "Copy assets into a regular folder at '$parent'."
                }
                $parent = Split-Path -Parent $parent
            }
            if (Test-Path -LiteralPath $destination) {
                $existing = Get-Item -LiteralPath $destination -Force
                if ($existing.PSIsContainer -or ($existing.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                    throw "Copy assets into a regular file at '$destination'."
                }
            }
            New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null
            Copy-Item -LiteralPath $asset.FullName -Destination $destination -Force
        }
        $board = Get-Item -LiteralPath (Join-Path $projectPath $board.Name)
        $schematic = Join-Path $projectPath ($board.BaseName + '.kicad_sch')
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
    Run-KiCad pcb render -o (Join-Path $temporaryPath 'pcb-3d-render.png') --width 1920 --height 1080 $board.FullName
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
    $gerbers = Join-Path $exports 'gerbers'
    if (Test-Path -LiteralPath $gerbers) {
        $item = Get-Item -LiteralPath $gerbers
        if (!$item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw 'The Gerber export destination must be a regular folder.'
        }
    }
    New-Item -ItemType Directory -Path $gerbers -Force | Out-Null
    foreach ($file in $fabricationFiles) {
        $destination = Join-Path $gerbers $file.Name
        if (Test-Path -LiteralPath $destination) {
            $item = Get-Item -LiteralPath $destination
            if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "Use a regular file for '$destination'."
            }
        }
        Copy-Item -LiteralPath $file.FullName -Destination $destination -Force
    }
    $gerberExtensions = @('.gbr', '.gbrjob', '.drl', '.gtl', '.gbl', '.gtp', '.gbp',
        '.gto', '.gbo', '.gts', '.gbs', '.gm1')
    Get-ChildItem -LiteralPath $gerbers -File |
        Where-Object { ($_.Extension -in $gerberExtensions -or $_.Extension -match '^\.g\d+$') -and
            $_.Name.StartsWith($board.BaseName + '-', [StringComparison]::OrdinalIgnoreCase) -and
            $_.Name -notin $fabricationFiles.Name } |
        ForEach-Object { Remove-Item -LiteralPath $_.FullName }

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
            '- [Individual Gerber and drill files](exports/gerbers)'
            '- [Gerbers and drill files](exports/gerbers.zip)'
            ''
            '## Components used'
            ''
            '<!-- List the key components and what they do. -->'
            ''
            '## What I learned'
            ''
            '<!-- Describe one thing you learned while designing this board. -->'
            ''
            '## Build status'
            ''
            '<!-- Describe the current fabrication and testing status. -->'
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

