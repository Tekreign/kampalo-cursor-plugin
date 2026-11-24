# Kampalo plugin for Perplexity

Perplexity package for Kampalo's hosted MCP server (`https://be.kampalo.com/mcp`). It is an [Agent Plugins](https://agent-plugins.org/specification) 1.0.0 bundle with the same server and skills as the ChatGPT package in `../chatgpt`.

Users connect with **OAuth**: Perplexity registers itself, the user signs in on Kampalo's page and clicks **Allow access**. No API key is needed. Perplexity skips connectors that need fixed headers, so `mcp.json` must never carry one. Requires Kampalo Solo, Pro or Agency; pauses, budget changes, ads alerts and ROAS rules need Pro or Agency.

| File | Purpose |
| --- | --- |
| `plugin.json` | Agent Plugins manifest (`name` and `description` are required by Perplexity) |
| `mcp.json` | The Kampalo MCP server (streamable HTTP) |
| `skills/` | Same skills as the ChatGPT package |
| `assets/logo.png` | 1024px logo |
| `build.ps1` | Builds `../dist/kampalo-perplexity.zip` |

## Build the ZIP

```powershell
./perplexity/build.ps1
```

`plugin.json` must be at the ZIP root, not inside a folder. The script writes forward-slash entry paths and leaves out `README.md` and `build.ps1`.

## Upload

Perplexity → **Plugins** → **Add custom** → **Upload plugin**, then choose `dist/kampalo-perplexity.zip`. To ship a new version, open the plugin → **More actions** → **Replace file**. Uploading again does not update a plugin already imported.

On Enterprise, an admin uploads it under **Organization settings → Plugins and skills** to share it with every member. Each member connects Kampalo with their own account.

Limits: 32 skills, 15 MCP servers, 1,000 files, 20 MB uncompressed.

## Test

Turn the plugin on, connect Kampalo, and ask:

- *How did my Google Ads campaigns perform this week?* → `google_ads_get_summary`, `google_ads_get_campaigns`
- *Compare my Google and Meta ROAS this month.* → `meta_insights_compare_platforms`
- *Propose pausing my lowest-ROAS Meta campaign.* → `automate_propose_pause`. The campaign stays live until you confirm.

Disconnect Kampalo and ask again. Perplexity must say Kampalo isn't connected and must not invent numbers.
