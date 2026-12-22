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

# ChatGPT's directory forbids generic "run any tool" executors and selling plans or credits,
# so its server URL (?toolsets=direct) lists no router tools and can't call billing_*.
# Rewrite the skills to match.
$router = 'run it by name through `kampalo_run_read_tool` or `kampalo_run_write_tool`; `kampalo_find_tools` shows its arguments.'
$billing = '(?m)^(\d+\. )\*\*Billing only when asked\.\*\*.*$'
Get-ChildItem -Recurse -Filter SKILL.md (Join-Path $root 'chatgpt\skills') | ForEach-Object {
    $text = [IO.File]::ReadAllText($_.FullName)
    $text = $text.Replace($router, 'it is not available in ChatGPT: say so and point the user to that page in Kampalo.')
    $text = [regex]::Replace($text, $billing, '$1**Billing stays in Kampalo.** No tool here sells, subscribes or charges; plans and payments are managed in Kampalo.')
    if ($text -match 'kampalo_run_|kampalo_find_tools|billing_') { throw "ChatGPT skill still names a router or billing tool: $($_.FullName)" }
    [IO.File]::WriteAllText($_.FullName, $text, (New-Object Text.UTF8Encoding $false))
}

# ChatGPT's guidelines also bar showing plans or promoting upgrades (saying a feature isn't
# on the user's plan is fine), so name no plan tiers there.
$plans = [ordered]@{
    ' Pauses, budget changes, ads alerts, ROAS rules and agents need Pro or Agency.' = ''
    ' Pro, Agency, or Solo with the SEO add-on |' = ' Depends on the account. |'
    '## Agents and approvals (Pro or Agency)' = '## Agents and approvals'
    ' (connecting needs a Solo, Pro or Agency plan)' = ''
    ': parts of the SEO suite need Pro, Agency, or Solo with the SEO add-on.' = ': some SEO features depend on what the account includes.'
    ' Do not buy add-ons or change the plan unless asked.' = ''
}
Get-ChildItem -Recurse -Filter *.md (Join-Path $root 'chatgpt\skills') | ForEach-Object {
    $text = [IO.File]::ReadAllText($_.FullName)
    foreach ($pair in $plans.GetEnumerator()) { $text = $text.Replace($pair.Key, $pair.Value) }
    if ($text -match '\bSolo\b|Pro or Agency|Pro, Agency|add-on') { throw "ChatGPT skill still names a plan: $($_.FullName)" }
    [IO.File]::WriteAllText($_.FullName, $text, (New-Object Text.UTF8Encoding $false))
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
