# Copies skills/ (the only copy to edit) into each package, then builds the upload ZIPs in dist/.
# Uses .NET directly: Compress-Archive on Windows PowerShell 5.1 writes backslash entry paths.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = $PSScriptRoot

foreach ($package in 'claude', 'chatgpt', 'perplexity', 'openclaw') {
    $target = Join-Path $root "$package\skills"
    if (Test-Path $target) { Remove-Item -Recurse -Force $target }
    Copy-Item -Recurse (Join-Path $root 'skills') $target
}

New-Item -ItemType Directory -Force (Join-Path $root 'dist') | Out-Null
foreach ($package in 'chatgpt', 'perplexity', 'openclaw') {
    $source = Join-Path $root $package
    $zip = Join-Path $root "dist\kampalo-$package.zip"
    if (Test-Path $zip) { Remove-Item $zip }
    $archive = [IO.Compression.ZipFile]::Open($zip, 'Create')
    try {
        Get-ChildItem -Recurse -File $source | Where-Object { $package -eq 'openclaw' -or $_.Name -ne 'README.md' } | ForEach-Object {
            $entry = $_.FullName.Substring($source.Length + 1).Replace('\', '/')
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $_.FullName, $entry)
        }
    } finally {
        $archive.Dispose()
    }
    Write-Output $zip
}
