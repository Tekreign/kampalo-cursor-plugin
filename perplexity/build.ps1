# Builds the Perplexity plugin ZIP with plugin.json at the ZIP root.
# Uses .NET directly: Compress-Archive on Windows PowerShell 5.1 writes backslash entry paths.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = $PSScriptRoot.TrimEnd('\')
$dist = Join-Path $root '..\dist'
New-Item -ItemType Directory -Force $dist | Out-Null
$zip = Join-Path (Resolve-Path $dist).Path 'kampalo-perplexity.zip'

if (Test-Path $zip) { Remove-Item $zip }
$archive = [IO.Compression.ZipFile]::Open($zip, 'Create')
try {
    Get-ChildItem -Recurse -File $root | Where-Object Name -notin 'README.md', 'build.ps1' | ForEach-Object {
        $entry = $_.FullName.Substring($root.Length + 1).Replace('\', '/')
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $_.FullName, $entry)
    }
} finally {
    $archive.Dispose()
}
Write-Output $zip
