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

# Skills may only promise what ChatGPT can call: chatgpt-overrides.json removes tools that
# ?toolsets=direct leaves out. An edit that no longer matches skills/ stops the build.
$overrides = [IO.File]::ReadAllText((Join-Path $root 'chatgpt-overrides.json')) | ConvertFrom-Json
foreach ($edit in $overrides) {
    $path = Join-Path $root "chatgpt\skills\$($edit.file)"
    $text = [IO.File]::ReadAllText($path).Replace("`r`n", "`n")
    if (-not $text.Contains($edit.from)) { throw "chatgpt-overrides.json no longer matches $($edit.file): $($edit.from)" }
    [IO.File]::WriteAllText($path, $text.Replace($edit.from, $edit.to), (New-Object Text.UTF8Encoding $false))
}
$unlisted = '`(boards_|team_|disconnect_|slack_|sa360_|bing_|agents_(undo|list_skills|list_memory|add_|delete_|get_policy|update_)|plan_(get_current|check)|\w+_moderation|connect_calendly)'
Get-ChildItem -Recurse -Filter *.md (Join-Path $root 'chatgpt\skills') | ForEach-Object {
    $text = [IO.File]::ReadAllText($_.FullName).Replace('signed-in account or personal key', 'signed-in account')
    if ($text -match $unlisted) { throw "ChatGPT skill names a tool ChatGPT cannot call ($($Matches[0])): $($_.FullName)" }
    [IO.File]::WriteAllText($_.FullName, $text, (New-Object Text.UTF8Encoding $false))
}

# The only categories OpenAI's upload accepts (plugin_category_unknown in
# https://developers.openai.com/plugins/deploy/submission-errors).
$categories = 'Productivity', 'Creativity', 'Developer Tools', 'Business & Operations', 'Data & Analytics', 'Communication',
    'Education & Research', 'Security', 'Finance', 'Healthcare', 'Travel', 'Entertainment', 'Other'
$category = ([IO.File]::ReadAllText((Join-Path $root 'chatgpt\plugin.json')) | ConvertFrom-Json).extensions.'com.openai'.interface.category
if ($categories -cnotcontains $category) { throw "OpenAI does not accept the category '$category'" }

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
