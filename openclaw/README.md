# Kampalo for OpenClaw

Ask OpenClaw about your marketing in [Kampalo](https://kampalo.com): Google Ads, Meta Ads, TikTok, GA4, SEO, Shopify, Facebook Page, Instagram and leads. OpenClaw can also make changes for you, such as pausing a campaign, changing a budget, messaging a lead or scheduling a report. OpenClaw shows each change and makes it only after you confirm, except for the few listed under "What happens at once" below. Some features you turn on, such as ROAS rules, follow-up sequences and report schedules, then act by themselves, as listed below.

![Kampalo](https://raw.githubusercontent.com/Tekreign/kampalo-cursor-plugin/main/assets/logo.svg)

## What you need

- A Kampalo **Solo**, **Pro** or **Agency** plan (pauses, budget changes, ads alerts, ROAS rules and agents need Pro or Agency)
- At least one platform connected in Kampalo (Google Ads, Meta Ads, GA4, Search Console or Shopify)

## Connect

Install the plugin:

```bash
openclaw plugins install kampalo
```

Then sign in to Kampalo once:

```bash
openclaw mcp login kampalo
```

A browser opens: sign in with your Kampalo email and password and select **Allow**. There is no API key to copy.

To use a personal `kmp_…` key from Kampalo **Settings → Plugins & API keys** instead, set it on the server:

```bash
openclaw mcp set kampalo '{"url":"https://be.kampalo.com/mcp?toolsets=all","transport":"streamable-http","headers":{"Authorization":"Bearer ${KAMPALO_MCP_API_KEY}"}}'
```

To disconnect, run `openclaw plugins uninstall kampalo`, or revoke access in Kampalo.

## Skills

| Skill | What it does |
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

## Try asking

- "Compare Google and Meta for the last 30 days."
- "Which Google Ads campaigns have ROAS under 1.5?"
- "What are my top Search Console queries this month?"
- "Propose pausing my worst Meta campaign."
- "Alert me if ROAS drops below 2."
- "Which keywords do my competitors rank for that I don't?"
- "Show new leads nobody has answered and draft a reply."
- "What are my Kampalo agents waiting for me to approve?"
- "Did my ads make a profit last month after product costs?"
- "Email me a PDF report for last month."
- "Draft replies to my unanswered Google reviews."

## What the plugin connects to

The plugin contains nine skills and one remote MCP server, `https://be.kampalo.com/mcp?toolsets=all`, run by Kampalo. It runs no code on your computer.

- **Reads** mostly return marketing data Kampalo has already synced for your account.
- **Changes** are sent from Kampalo to the platform concerned, such as Google Ads, Meta, WhatsApp, your mailbox or WordPress.

## What Kampalo keeps and shares

- **Kept in your Kampalo account:** the data synced from the platforms you connect; what you create, such as leads, rules, reports, boards and the messages you send; your Kai chats; and a log of each tool call (the tool's name, the AI app, the time, how long it took and whether it worked). The log does not keep what you asked or what came back.
- **Leads are deleted after 24 months** by default. You can change that in lead settings, or set 0 to keep them until you delete them.
- **Lead data leaves Kampalo only where you send it:** a webhook or Google Sheet you set up, a message you send, or lead stages sent to Meta or Google Ads as conversions when you turn that on in lead settings (it is off by default).
- Access uses OAuth and is limited to your Kampalo account and your role's permissions.

## What needs your confirm

Most changes first return a preview. Nothing happens until OpenClaw calls the tool again with your confirmation.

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
- **Kampalo agents** look at your accounts on a schedule and propose changes for you to approve. In the Kampalo app an admin can also let small pauses and budget changes go live without approval, within set limits; OpenClaw cannot turn that on.
- **Lead conversions** send lead stages to Meta or Google Ads when that is turned on in lead settings.

## What the tools can do in your name

This list covers every tool on the server, including tools left out of the default list that OpenClaw can still run by name or through `kampalo_run_write_tool`.

- **Send**
  - An email to one lead per call, from your own connected Gmail or Outlook, so they see it is from you.
  - WhatsApp, Messenger and Instagram messages, one lead per call, only to a lead who messaged you on that channel first.
  - No tool takes a list of email addresses or phone numbers. OpenClaw adds leads one per call, and importing a CSV of leads is only in the Kampalo app.
  - OpenClaw cannot message, invite or enroll a lead who opted out. Leads added through OpenClaw are never messaged automatically.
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
- **Pay:** OpenClaw never charges a card. Starting a plan, buying Kai tokens or adding a card returns a Stripe link that you open and pay yourself. OpenClaw can cancel a plan at the end of the paid period.
- **Change access**
  - Add team members with a first password, edit or remove them, and change their roles and which brands, ad accounts and campaigns they see.
  - Add ad accounts and campaigns to a brand.
  - Connect or disconnect Google, Meta, Shopify, WhatsApp, Slack, WordPress, calendars, mailboxes, Bing, BigQuery and AI keys, optionally deleting their data.
  - Replace the Google lead webhook key or the outbound webhook secret, which stops whatever still uses the old one.
  - Change agent limits, such as the largest budget change they may propose. Letting agents act without approval can only be turned on in the Kampalo app.
  - Disconnect AI apps from your Kampalo account.

## Changes

- **0.6.12:** no tool takes a list of email addresses or phone numbers: lead import and Meta conversion events are no longer tools, and leads are added one per call. The list above now names every tool that sends, publishes, deletes, pays or changes access, including tools outside the default list.
- **0.6.11:** this list of changes.
- **0.6.10:** the automation skill says what billing really does: no tool charges a card, and paying always happens on a Stripe page you open yourself.
- **0.6.9:** the plugin descriptions no longer say every change waits for your confirm.
- **0.6.6:** this README lists what Kampalo keeps and shares, what happens at once, and what runs by itself after you turn it on. Agent auto-approve can be turned on only in the Kampalo app.
- **0.6.5:** new Meta campaigns, ad sets and ads are always created paused; deleting a rule needs your confirm; invitations are never sent to a lead who opted out.

## Privacy and support

- Privacy policy: https://kampalo.com/privacy
- Support: https://kampalo.com/help

## License

MIT. See [LICENSE](LICENSE).
