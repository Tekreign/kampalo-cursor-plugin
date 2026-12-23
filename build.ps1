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

# The Claude and ChatGPT directories allow no "run any tool" executor and must see every tool the
# plugin can reach, so both connect to a fixed list (plain /mcp for Claude, ?toolsets=direct for
# ChatGPT) with no router or billing tools. Rewrite their skills to match.
$router = 'run it by name through `kampalo_run_read_tool` or `kampalo_run_write_tool`; `kampalo_find_tools` shows its arguments.'
$billing = '(?m)^(\d+\. )\*\*Billing only when asked\.\*\*.*$'
foreach ($app in @{ package = 'claude'; name = 'Claude' }, @{ package = 'chatgpt'; name = 'ChatGPT' }) {
    Get-ChildItem -Recurse -Filter SKILL.md (Join-Path $root "$($app.package)\skills") | ForEach-Object {
        $text = [IO.File]::ReadAllText($_.FullName)
        $text = $text.Replace($router, "it is not available in $($app.name): say so and point the user to that page in Kampalo.")
        $text = [regex]::Replace($text, $billing, '$1**Billing stays in Kampalo.** No tool here sells, subscribes or charges; plans and payments are managed in Kampalo.')
        if ($text -match 'kampalo_run_|kampalo_find_tools|billing_') { throw "Skill still names a router or billing tool: $($_.FullName)" }
        [IO.File]::WriteAllText($_.FullName, $text, (New-Object Text.UTF8Encoding $false))
    }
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

# Skills may only promise what the app can call: fixed-list-overrides.json removes tools the fixed
# lists leave out ("only" limits an edit to one package). An edit that no longer matches skills/ stops the build.
$overrides = [IO.File]::ReadAllText((Join-Path $root 'fixed-list-overrides.json')) | ConvertFrom-Json
foreach ($package in 'claude', 'chatgpt') {
    foreach ($edit in $overrides) {
        if ($edit.only -and $edit.only -ne $package) { continue }
        $path = Join-Path $root "$package\skills\$($edit.file)"
        $text = [IO.File]::ReadAllText($path).Replace("`r`n", "`n")
        if (-not $text.Contains($edit.from)) { throw "fixed-list-overrides.json no longer matches $package $($edit.file): $($edit.from)" }
        [IO.File]::WriteAllText($path, $text.Replace($edit.from, $edit.to), (New-Object Text.UTF8Encoding $false))
    }
}

# claude/README.md names every tool Claude can call (backend: manage.py mcp_tool_table). A Claude
# skill may name no other tool.
$listed = [regex]::Matches([IO.File]::ReadAllText((Join-Path $root 'claude\README.md')), '(?m)^\| `(\w+)` \| (Read|Change) \|') | ForEach-Object { $_.Groups[1].Value }
$arguments = 'google_ads', 'meta_ads', 'google_customer_id', 'meta_ad_account_id', 'ai_sessions', 'meta_leads', 'meta_messaging'  # values, not tools
if ($listed.Count -lt 100) { throw 'claude/README.md has no tool list' }
$families = ($listed | ForEach-Object { $_.Split('_')[0] } | Sort-Object -Unique) + 'billing', 'boards', 'team', 'disconnect', 'slack', 'sa360', 'bing', 'kai', 'kampalo'
Get-ChildItem -Recurse -Filter *.md (Join-Path $root 'claude\skills') | ForEach-Object {
    $file = $_.FullName
    foreach ($match in [regex]::Matches([IO.File]::ReadAllText($file), '`([a-z0-9]+(?:_[a-z0-9]+)+)`')) {
        $name = $match.Groups[1].Value
        if ($families -contains $name.Split('_')[0] -and ($listed + $arguments) -notcontains $name) { Write-Warning "Not a listed tool: $name in $file"; $script:bad = $true }
    }
}
if ($script:bad) { throw 'A Claude skill names something that is not in the tool list in claude/README.md' }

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
