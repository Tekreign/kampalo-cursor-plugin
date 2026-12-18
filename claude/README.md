# Kampalo for Claude

Ask Claude about your marketing in [Kampalo](https://kampalo.com): Google Ads, Meta Ads, TikTok, GA4, SEO, Shopify, Facebook Page, Instagram and leads. Claude can also make changes for you, such as pausing a campaign, changing a budget, messaging a lead or scheduling a report. Claude shows each change and makes it only after you confirm, except for the few listed under "What happens at once" below. A ROAS rule or follow-up sequence you turn on then acts by itself, as described below.

![Kampalo](assets/logo.svg)

## What you need

- A Kampalo **Solo**, **Pro** or **Agency** plan (pauses, budget changes, ads alerts, ROAS rules and agents need Pro or Agency)
- At least one platform connected in Kampalo (Google Ads, Meta Ads, GA4, Search Console or Shopify)

## Connect

Install the plugin, then use any Kampalo skill or ask about your campaigns. Claude asks you to connect Kampalo the first time: sign in with your Kampalo email and password and select **Allow**. There is no API key to copy.

To disconnect, remove the Kampalo connector in Claude's settings.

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

The plugin contains nine skills and one remote MCP server, `https://be.kampalo.com/mcp`, run by Kampalo. It runs no code on your computer.

- **Reads** mostly return marketing data Kampalo has already synced for your account.
- **Changes** are sent from Kampalo to the platform concerned, such as Google Ads, Meta, WhatsApp, your mailbox or WordPress.
- Kampalo stores what you ask it to keep, such as leads, rules, reports and the messages you send, in your Kampalo account. Lead data also goes to a webhook or Google Sheet only if you set one up.
- Access uses OAuth and is limited to your Kampalo account and your role's permissions.

## What needs your confirm

Most changes first return a preview. Nothing happens until Claude calls the tool again with your confirmation.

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
  - Claude cannot message, invite or enroll a lead who opted out.
  - Leads you add or import through Claude are never messaged automatically.
  - Report emails go to you, to one other address per request, to people in your Kampalo workspace, or to the recipients already saved on a schedule in the Kampalo app. Claude never takes a list of addresses to mail.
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
- **Pay:** Claude never charges a card. Starting a plan, buying Kai tokens or adding a card returns a Stripe link that you open and pay yourself. Claude can cancel a plan at the end of the paid period.
- **Change access**
  - Add, edit or remove team members, and change their roles and which brands, ad accounts and campaigns they see.
  - Connect or disconnect Google, Meta, Shopify and other platforms, optionally deleting their data.
  - Disconnect AI apps from your Kampalo account.

## Privacy and support

- Privacy policy: https://kampalo.com/privacy
- Support: https://kampalo.com/help

## License

MIT. See [LICENSE](LICENSE).
