# Kampalo plugins for AI assistants

[![Kampalo MCP connector – tool definition quality and endpoint health on Glama](https://glama.ai/mcp/connectors/com.kampalo/kampalo/badges/score.svg)](https://glama.ai/mcp/connectors/com.kampalo/kampalo)

Kampalo's hosted MCP server for AI assistants, packaged for Grok Build, Cursor, Claude, Gemini CLI, ChatGPT and Perplexity. Assistants can read your ads, analytics, SEO, Shopify and leads data, and make changes after you confirm them; ROAS rules and follow-up sequences you turn on then act by themselves (see below).

The server has over 500 tools, covering almost everything a person can do in the Kampalo app. The app's roles and plan limits apply to every call. In-app Kai chat is separate.

## Installation

After the plugin is listed in the [xAI marketplace](https://github.com/xai-org/plugin-marketplace), in Grok Build run `/plugin`, search **Kampalo**, and install.

Until then, install from the plugin repo:

```text
grok plugin install Tekreign/kampalo-cursor-plugin
```

Set `KAMPALO_MCP_API_KEY` to your personal `kmp_…` key from Kampalo **Settings → Plugins & API keys** (Solo, Pro and Agency). On first tool use Grok calls `https://be.kampalo.com/mcp` with `Authorization: Bearer …`.

Your personal key already identifies you, so tools need no `user_id` or `user_email`.

## Cursor

The same repo ships Cursor packaging next to the Grok files. Both use the same `skills/` and the same MCP server.

| Grok Build | Cursor |
| --- | --- |
| `.grok-plugin/plugin.json` | `.cursor-plugin/plugin.json` |
| `.mcp.json` (`${KAMPALO_MCP_API_KEY}`) | `mcp.json` (`${env:KAMPALO_MCP_API_KEY}`) |

1. Generate a key in Kampalo **Settings → Plugins & API keys**.
2. Set it in the environment Cursor starts from, then restart Cursor:

   ```powershell
   setx KAMPALO_MCP_API_KEY "kmp_..."
   ```

   ```bash
   export KAMPALO_MCP_API_KEY="kmp_..."   # in ~/.zshrc or ~/.bashrc
   ```

3. Install the plugin from this repo in Cursor. Check **Settings → MCP** shows `kampalo` connected, then ask: *Brief Google vs Meta in Kampalo.*

Without the plugin, the same server works from a project or user `~/.cursor/mcp.json` by copying the `kampalo` entry from `mcp.json`.

## Claude (claude.ai, Cowork, Claude Code)

The Claude plugin lives in [`claude/`](claude/) and is what the Claude directory lists. It uses OAuth: Claude asks you to sign in to Kampalo the first time, so there is no `KAMPALO_MCP_API_KEY` to set.

Install in Claude Code from this repo's marketplace (`.claude-plugin/marketplace.json` points at `./claude`):

```text
/plugin marketplace add Tekreign/kampalo-cursor-plugin
/plugin install kampalo@kampalo
```

Run `/mcp`, choose `kampalo`, and sign in to Kampalo when prompted.

## Gemini CLI

```text
gemini extensions install https://github.com/Tekreign/kampalo-cursor-plugin
```

Already installed? Run `gemini extensions update kampalo`. Gemini asks you to sign in to Kampalo on first use.

The extension connects with `?toolsets=router`, which lists three tools (find, run a read tool, run a write tool) instead of the full list, so the tool list stays inside Gemini's limits.

## ChatGPT and Perplexity

[`chatgpt/`](chatgpt/) and [`perplexity/`](perplexity/) are Agent Plugins bundles that connect with OAuth. Build their upload ZIPs with `build.ps1`; each folder's README has the upload steps.

## Editing skills

Edit only `skills/`, then run `./build.ps1`. It copies the skills into `claude/`, `chatgpt/` and `perplexity/` and rebuilds the ZIPs in `dist/`. Raise the version in every plugin manifest when you release. `server.json` describes the hosted server, so raise it only when that listing changes, then publish it to the MCP Registry.

## What needs your confirm

Most changes first return a preview. Nothing happens until your AI app calls the tool again with your confirmation.

### What happens at once

These run as soon as you ask, without a second confirmation:

- Saving or editing an ads or SEO alert rule. Alerts only notify you.
- Saving a ROAS pause rule. It is saved switched off and in dry run; turning it live needs your confirmation.
- Proposing a pause or budget change. A proposal changes nothing until you confirm it.
- Dismissing a proposal.
- Emailing a report to yourself.

### What runs by itself after you turn it on

- **A live ROAS rule** pauses a campaign when its ROAS stays under your threshold, without asking each time. It has a cooldown and a daily cap.
- **An active follow-up sequence** messages new leads from your lead forms or chats on a schedule. It stops when they reply or their stage changes, and it never messages someone who opted out.

## What the tools can do in your name

- **Send**
  - An email to one lead at a time, from your own connected Gmail or Outlook, so they see it is from you.
  - WhatsApp, Messenger and Instagram messages only to a lead who messaged you on that channel first.
  - An AI app cannot message, invite or enroll a lead who opted out.
  - Leads you add or import through an AI app are never messaged automatically.
  - Report emails go to you, to one other address per request, to people in your Kampalo workspace, or to the recipients already saved on a schedule in the Kampalo app. Kampalo never takes a list of addresses to mail.
  - Calendar invites for a meeting with one lead, and test messages to your own Slack.
- **Publish**
  - Create and edit Meta campaigns, ad sets and ads; new ones are always created paused, and turning them on is a separate change.
  - Pause Google Ads and Meta campaigns, and change campaign budgets.
  - Reply to Google reviews.
  - Send WordPress drafts and update page titles and descriptions.
  - Submit sitemaps and URLs to Google and Bing.
  - Share boards by link.
- **Delete**
  - Leads, tasks and lead settings.
  - Meta campaigns, ad sets and ads; Facebook and Instagram comments (or hide them).
  - Sitemaps, report schedules and templates, boards, and alert and automation rules.
  - Notifications, mailboxes, and brands and their data.
  - Team member accounts.
- **Pay:** Kampalo never charges a card. Starting a plan, buying Kai tokens or adding a card returns a Stripe link that you open and pay yourself. Your AI app can cancel a plan at the end of the paid period.
- **Change access**
  - Add, edit or remove team members, and change their roles and which brands, ad accounts and campaigns they see.
  - Connect or disconnect Google, Meta, Shopify and other platforms, optionally deleting their data.
  - Disconnect AI apps from your Kampalo account.

## Network and credentials

| What | Value |
| --- | --- |
| MCP endpoint | `https://be.kampalo.com/mcp` (streamable HTTP) |
| Fewer tools | Add `?toolsets=paid,seo` for some groups, or `?toolsets=router` for three tools that reach all of them. Groups: `paid`, `seo`, `analytics`, `commerce`, `content`, `automate`, `reports`, `leads`, `account`, `workspace` |
| Auth | Grok and Cursor: `Authorization: Bearer ${KAMPALO_MCP_API_KEY}`. The others: OAuth sign-in |
| Secret | Personal `kmp_…` key from Kampalo **Settings → Plugins & API keys** (Solo, Pro and Agency). Scoped to your account, plan and role. |

The plugin talks only to that MCP host. It does not read local `.env` / SSH keys or send telemetry elsewhere.

## What it can do

- **Read:** Google Ads, Meta Ads, TikTok, SA360, GA4, Search Console, Bing, Lighthouse, Shopify, profit, Facebook Page, Instagram, Google reviews, leads and boards
- **Campaigns:** propose and confirm pauses and budget changes, enable campaigns, create and edit Meta campaigns
- **Watch:** ads and SEO alerts, ROAS pause rules (dry run until you turn them on), Kampalo agents and their approval queue
- **Work:** leads, messages and sequences, content briefs, review replies, reports and schedules
- **Set up:** connect platforms with a sign-in link, manage brands, team access and the plan

## Safety

- Pause and budget proposals change nothing live until `automate_confirm_action` with `confirm=true`. Budget proposals are limited to 20% up or down.
- Other changes return a preview until they are called with `confirm=true`. Ads and SEO alert rules are saved at once.
- ROAS rules go live only with `confirm_live=true`.
- View-only users cannot confirm changes, and rules need an admin.

## Layout

```text
kampalo-cursor-plugin/
├── skills/                          the only copy to edit
├── build.ps1                        copies skills and builds the ZIPs
├── .grok-plugin/, .mcp.json         Grok Build
├── .cursor-plugin/, mcp.json        Cursor
├── .claude-plugin/, claude/         Claude
├── gemini-extension.json, GEMINI.md Gemini CLI
├── chatgpt/
├── perplexity/
└── server.json                      MCP Registry
```

## Skills

| Skill | When |
| --- | --- |
| `campaign-performance-brief` | Answers questions about Google Ads, Meta Ads, TikTok, GA4, creatives and budget pacing |
| `store-and-profit` | Shopify sales, products, repeat customers, lifetime value, costs and contribution margin |
| `seo-and-content` | Search Console, rankings, competitors, AI visibility, site audits and content briefs |
| `social-and-reviews` | Facebook Page and Instagram results, comments and moderation, Google review replies |
| `leads-and-conversations` | Leads, stages, follow-up tasks, messages by email, WhatsApp, Messenger and Instagram, and sequences |
| `meta-campaign-builder` | Builds and edits Meta campaigns, ad sets and ads, paused until you approve them |
| `client-reports` | Reports by email or on a schedule, templates, branding, boards and share links |
| `automate-kampalo-work` | Pauses, campaign budgets, alerts, ROAS rules, agents and approvals |
| `workspace-setup` | Connections, brands, team access, data syncs and monthly spend targets |

## Example prompts

**Read**

> Brief Google vs Meta. Which campaigns have the worst ROAS?

**Propose (no live pause)**

> Propose pausing the worst ROAS Google campaign. Do not confirm yet.

Expect `automate_propose_pause` and a pending `action_id`. The live campaign status must stay ENABLED.

**Confirm (live pause)**

> Confirm pause for action `<id>`.

Expect `automate_confirm_action` with `confirm=true`. Campaign becomes PAUSED (needs valid Google/Meta tokens).

**Watchdog**

> Create a dry-run rule: pause Google campaigns if ROAS stays below 1 for 3 days with at least $10 spend. Do not enable live.

Expect `automate_upsert_automation_rule` with `dry_run=true`, `is_active=false`.

**Failure**

Stop MCP and ask again. The bot must not claim a pause or a saved rule.

## License

MIT
