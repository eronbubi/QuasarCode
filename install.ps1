# Installs QuasarCode Terminal 0.1.0 for the current user. No administrator rights needed.
#   irm https://raw.githubusercontent.com/eronbubi/QuasarCode/main/install.ps1 | iex
# It downloads the release file from GitHub, checks its SHA-256, puts quasarcode.exe into
# %LOCALAPPDATA%\Programs\QuasarCodeTerminal and adds that folder to your PATH.
# Remove: delete that folder and take it out of your PATH. Chats and settings are in %USERPROFILE%\.quasarcode\cli.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    $version = '0.1.0'
    $sha256 = '33fedf2bba736499bf1a0a30e812886e30bac2368c11733c6ad44bd8398b3afc'
    $url = "https://github.com/eronbubi/QuasarCode/releases/download/terminal-v$version/quasarcode-$version-win-x64.zip"
    # For tests: another folder, another source, and no change of PATH
    $dir = if ($env:QUASARCODE_DIR) { $env:QUASARCODE_DIR } else { Join-Path $env:LOCALAPPDATA 'Programs\QuasarCodeTerminal' }
    if ($env:QUASARCODE_URL) { $url = $env:QUASARCODE_URL }

    if (-not [Environment]::Is64BitOperatingSystem) { Write-Host 'QuasarCode Terminal needs 64-bit Windows.' -ForegroundColor Red; return }
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('quasarcode-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tmp | Out-Null
    try {
        Write-Host "Downloading QuasarCode Terminal $version ..."
        $zip = Join-Path $tmp 'quasarcode.zip'
        Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip
        $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $zip).Hash.ToLower()
        if ($hash -ne $sha256) { throw "The downloaded file is not the expected one (SHA-256 $hash). Nothing was installed." }
        Expand-Archive -LiteralPath $zip -DestinationPath (Join-Path $tmp 'files')
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        try { Copy-Item -Force -Path (Join-Path $tmp 'files\*') -Destination $dir }
        catch { throw "Could not write to $dir. Close all windows that run quasarcode and try again." }
    }
    catch { Write-Host $_.Exception.Message -ForegroundColor Red; return }
    finally { Remove-Item -Recurse -Force -LiteralPath $tmp -ErrorAction SilentlyContinue }

    if (-not $env:QUASARCODE_DIR) {
        # read and write the raw value, so that entries such as %USERPROFILE%\bin stay as they are
        $key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $true)
        $path = [string]$key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')
        if (($path -split ';' | ForEach-Object { $_.TrimEnd('\') }) -notcontains $dir) {
            $new = (@($path.TrimEnd(';'), $dir) | Where-Object { $_ }) -join ';'
            $key.SetValue('Path', $new, [Microsoft.Win32.RegistryValueKind]::ExpandString)
            # tells running programs that the environment has changed
            [Environment]::SetEnvironmentVariable('QUASARCODE_INSTALL', '1', 'User')
            [Environment]::SetEnvironmentVariable('QUASARCODE_INSTALL', $null, 'User')
        }
        $key.Close()
        if (($env:Path -split ';') -notcontains $dir) { $env:Path = "$env:Path;$dir" }
    }

    Write-Host "QuasarCode Terminal $version is installed." -ForegroundColor Green
    $ollama = Get-Command ollama -ErrorAction SilentlyContinue
    if (-not $ollama) { Write-Host 'Next: install Ollama from https://ollama.com/download, it runs the models.' }
    Write-Host 'Then get a model:      quasarcode install qwen3.5:4b'
    Write-Host 'And start in a folder: quasarcode'
}
