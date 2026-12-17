# Kampalo plugin for ChatGPT

ChatGPT package for Kampalo's hosted MCP server (`https://be.kampalo.com/mcp`). Same skills and server as the Claude plugin in `../claude`.

Users connect with **OAuth**: ChatGPT registers itself, the user signs in on Kampalo's page and clicks **Allow access**. No API key is needed. Requires Kampalo Solo, Pro or Agency; pauses, budget changes, ads alerts, ROAS rules and agents need Pro or Agency.

| File | Purpose |
| --- | --- |
| `plugin.json` | Agent Plugins manifest with the `com.openai` listing, review test cases and publication settings |
| `mcp.json` | The Kampalo MCP server (streamable HTTP) |
| `skills/` | Copied from `../skills` by `build.ps1` |
| `assets/` | `logo.png` (1024px) and `icon.png` (256px) |

## Build the ZIP

```powershell
./build.ps1   # from the repo root; also copies ../skills here
```

Upload it at [platform.openai.com/plugins](https://platform.openai.com/plugins). Before uploading, set `demo_recording_url` and check `publication.countries` in `plugin.json`. Reviewer credentials go in the dashboard form, never in the ZIP.

## Test before submitting

ChatGPT → Settings → Security and login → **Developer mode**, then Plugins → **+** → Connection → `https://be.kampalo.com/mcp`.
