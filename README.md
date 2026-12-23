# Kampalo plugins for AI assistants

[![Kampalo MCP connector – tool definition quality and endpoint health on Glama](https://glama.ai/mcp/connectors/com.kampalo/kampalo/badges/score.svg)](https://glama.ai/mcp/connectors/com.kampalo/kampalo)

Kampalo's hosted MCP server for AI assistants, packaged for Grok Build, Cursor, Claude, Gemini CLI, ChatGPT and Perplexity. Assistants can read your ads, analytics, SEO, Shopify and leads data, and make changes after you confirm them; some features you turn on, such as ROAS rules, follow-up sequences and report schedules, then act by themselves (see below).

The server has over 500 tools. Which of them an app can reach depends on its address: Claude uses the plain address, a fixed list of 324 tools that are all named in [`claude/README.md`](claude/README.md), and can call nothing else. Cursor, Grok, Perplexity and OpenClaw use `?toolsets=all`, which adds tools that find and run the rest. The app's roles and plan limits apply to every call. In-app Kai chat is separate.

## Installation

After the plugin is listed in the [xAI marketplace](https://github.com/xai-org/plugin-marketplace), in Grok Build run `/plugin`, search **Kampalo**, and install.

Until then, install from the plugin repo:

```text
grok plugin install Tekreign/kampalo-cursor-plugin
```

Set `KAMPALO_MCP_API_KEY` to your personal `kmp_…` key from Kampalo **Settings → Plugins & API keys** (Solo, Pro and Agency). On first tool use Grok calls `https://be.kampalo.com/mcp?toolsets=all` with `Authorization: Bearer …`.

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

Edit only `skills/`, then run `./build.ps1`. It copies the skills into each package, removes what Claude and ChatGPT cannot call (`fixed-list-overrides.json`), checks that Claude's skills name only tools listed in `claude/README.md`, and rebuilds the ZIPs in `dist/`. When the server's tools change, replace that list with the output of `manage.py mcp_tool_table` from the backend. Raise the version in every plugin manifest when you release. `server.json` describes the hosted server, so raise it only when that listing changes, then publish it to the MCP Registry.

## What Kampalo keeps and shares

- **Kept in your Kampalo account:** the data synced from the platforms you connect; what you create, such as leads, rules, reports, boards and the messages you send; your Kai chats; and a log of each tool call (the tool's name, the AI app, the time, how long it took and whether it worked). The log does not keep what you asked or what came back.
- **Leads are deleted after 24 months** by default. You can change that in lead settings, or set 0 to keep them until you delete them.
- **Lead data leaves Kampalo only where you send it:** a webhook or Google Sheet you set up, a message you send, or lead stages sent to Meta or Google Ads as conversions when you turn that on in lead settings (it is off by default).
- Access uses OAuth and is limited to your Kampalo account and your role's permissions.

## What needs your confirm

Most changes first return a preview. Nothing happens until your AI app calls the tool again with your confirmation.

### What happens at once

These run as soon as you ask, without a second confirmation:

- Saving or editing an ads or SEO alert rule. Alerts only notify you.
- Saving a ROAS pause rule. It is saved switched off and in dry run; turning it live needs your confirmation.
- Proposing a pause or budget change. A proposal changes nothing until you confirm it.
- Dismissing a proposal.
- Emailing a report to yourself.
- Asking Kai a question. Kai only reads, but each question uses Kai tokens and the chat is saved.

### What runs by itself after you turn it on

Each of these is off until you (or someone on your team) turns it on, and then acts without asking each time:

- **A live ROAS rule** pauses a campaign when its ROAS stays under your threshold. It has a cooldown and a daily cap.
- **An active follow-up sequence** messages new leads from your lead forms or chats on a schedule. It never messages someone who opted out, and by default it stops when they reply or their stage changes.
- **A report schedule** emails the report on its schedule to the people chosen for it.
- **Comment auto-moderation** hides or flags comments on your Facebook Page and Instagram that score as toxic. With auto-hide off, it only flags them.
- **Kampalo agents** look at your accounts on a schedule and propose changes for you to approve. In the Kampalo app an admin can also let small pauses and budget changes go live without approval, within set limits; your AI app cannot turn that on.
- **Lead conversions** send lead stages to Meta or Google Ads when that is turned on in lead settings.

## What the tools can do in your name

This list covers every tool on the server, including those reached through `kampalo_run_write_tool`. Claude and ChatGPT reach fewer: see their own READMEs.

- **Send**
  - An email to one lead per call, from your own connected Gmail or Outlook, so they see it is from you.
  - WhatsApp, Messenger and Instagram messages, one lead per call, only to a lead who messaged you on that channel first.
  - No tool takes a list of email addresses or phone numbers. Your AI app adds leads one per call, and importing a CSV of leads is only in the Kampalo app.
  - Your AI app cannot message, invite or enroll a lead who opted out. Leads added through your AI app are never messaged automatically.
  - Create, edit and turn on follow-up sequences. An active sequence messages new leads from your lead forms and chats on its schedule, and skips anyone who opted out.
  - Report emails go to you, to one other address per request, or to people in your Kampalo workspace. Running a saved schedule now emails the recipients already saved on it.
  - A calendar invite for a meeting with one lead. Cancelling a meeting emails the guest.
  - A test message to your own Slack.
  - Lead data to a Google Sheet or a webhook address you set, and lead stages to Meta or Google Ads as conversions when you turn that on.
  - Page addresses and sitemaps to Google and Bing for indexing.
- **Publish**
  - Create and edit Meta campaigns, ad sets and ads. New ones are always created paused, and turning them on is a separate change. Create Meta pixels.
  - Pause or turn on Google Ads and Meta campaigns (turning one on starts spending), and change campaign budgets.
  - Approve a change proposed by a Kampalo agent or rule, which then goes live, and undo an applied pause or budget change.
  - Reply to Google reviews; hide Facebook and Instagram comments; set up and run comment auto-moderation.
  - Send WordPress drafts and update page titles and descriptions.
  - Share boards by link.
- **Delete**
  - Leads, tasks, branches, lead Sheets, sequences and mailboxes; cancel meetings.
  - Meta campaigns, ad sets and ads; Facebook and Instagram comments.
  - Report schedules and templates, boards and share links, budgets, Kai chats, notifications, agent memory, and alert and automation rules.
  - Sitemaps, competitor sites, AI visibility prompts, tracked backlinks and Clarity projects.
  - Brands and their data, and team member accounts.
- **Pay:** Your AI app never charges a card. Starting a plan, buying Kai tokens or adding a card returns a Stripe link that you open and pay yourself. Your AI app can cancel a plan at the end of the paid period.
- **Change access**
  - Add team members with a first password, edit or remove them, and change their roles and which brands, ad accounts and campaigns they see.
  - Add ad accounts and campaigns to a brand.
  - Connect or disconnect Google, Meta, Shopify, WhatsApp, Slack, WordPress, calendars, mailboxes, Bing, BigQuery and AI keys, optionally deleting their data.
  - Replace the Google lead webhook key or the outbound webhook secret, which stops whatever still uses the old one.
  - Change agent limits, such as the largest budget change they may propose. Letting agents act without approval can only be turned on in the Kampalo app.
  - Disconnect AI apps from your Kampalo account.

## Changes

- **0.6.13:** the plain server address is now a fixed list of tools, used by Claude. The other plugins use `?toolsets=all` and keep every tool.
- **0.6.12:** no tool takes a list of email addresses or phone numbers: lead import and Meta conversion events are no longer tools, and leads are added one per call. The list above now names every tool that sends, publishes, deletes, pays or changes access, including tools outside the default list.
- **0.6.11:** this list of changes.
- **0.6.10:** the automation skill says what billing really does: no tool charges a card, and paying always happens on a Stripe page you open yourself.
- **0.6.9:** the plugin descriptions no longer say every change waits for your confirm.
- **0.6.6:** this README lists what Kampalo keeps and shares, what happens at once, and what runs by itself after you turn it on. Agent auto-approve can be turned on only in the Kampalo app.
- **0.6.5:** new Meta campaigns, ad sets and ads are always created paused; deleting a rule needs your confirm; invitations are never sent to a lead who opted out.

## Network and credentials

| What | Value |
| --- | --- |
| MCP endpoint | `https://be.kampalo.com/mcp` (streamable HTTP) |
| Which tools | No query: a fixed list. `?toolsets=all`: that list plus three tools that find and run the rest. `?toolsets=router`: only those three. `?toolsets=paid,seo`: only some groups. Groups: `paid`, `seo`, `analytics`, `commerce`, `content`, `automate`, `reports`, `leads`, `account`, `workspace` |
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
- Other changes return a preview until they are called with `confirm=true`. The exceptions are listed under "What happens at once" above.
- Agent auto-approve can be turned on only in the Kampalo app, not over MCP.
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
