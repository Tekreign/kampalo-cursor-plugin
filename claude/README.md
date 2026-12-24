# Kampalo for Claude

Ask Claude about your marketing in [Kampalo](https://kampalo.com): Google Ads, Meta Ads, TikTok, GA4, SEO, Shopify, Facebook Page, Instagram and leads. Claude can also make changes for you, such as pausing a campaign, changing a budget, messaging a lead or scheduling a report. Claude shows each change and makes it only after you confirm, except for the few listed under "What happens at once" below. Some features you turn on, such as ROAS rules, follow-up sequences and report schedules, then act by themselves, as listed below.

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
| `social-and-reviews` | Facebook Page and Instagram results and comments, Google review replies |
| `leads-and-conversations` | Leads, stages, follow-up tasks, messages by email, WhatsApp, Messenger and Instagram, and sequences |
| `meta-campaign-builder` | Builds and edits Meta campaigns, ad sets and ads, paused until you approve them |
| `client-reports` | Reports by email or on a schedule |
| `automate-kampalo-work` | Pauses, campaign budgets, alerts, ROAS rules, agents and approvals |
| `workspace-setup` | Connections, brands, data syncs and monthly spend targets |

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

## What Kampalo keeps and shares

- **Kept in your Kampalo account:** the data synced from the platforms you connect; what you create, such as leads, rules, reports, boards and the messages you send; your chats with Kai in the Kampalo app; and a log of each tool call (the tool's name, the AI app, the time, how long it took and whether it worked). The log does not keep what you asked or what came back.
- **Leads are deleted after 24 months** by default. You can change that in lead settings, or set 0 to keep them until you delete them.
- **Lead data leaves Kampalo only where you send it:** a webhook or Google Sheet you set up, a message you send, or lead stages sent to Meta or Google Ads as conversions when you turn that on in lead settings (it is off by default).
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

Each of these is off until you (or someone on your team) turns it on, and then acts without asking each time:

- **A live ROAS rule** pauses a campaign when its ROAS stays under your threshold. It has a cooldown and a daily cap.
- **An active follow-up sequence** messages new leads from your lead forms or chats on a schedule. It never messages someone who opted out, and by default it stops when they reply or their stage changes.
- **A report schedule** emails the report on its schedule to the people chosen for it.
- **Comment auto-moderation**, which is turned on only in the Kampalo app, hides or flags comments on your Facebook Page and Instagram that score as toxic. With auto-hide off, it only flags them.
- **Kampalo agents** look at your accounts on a schedule and propose changes for you to approve. In the Kampalo app an admin can also let small pauses and budget changes go live without approval, within set limits; Claude cannot turn that on.
- **Lead conversions** send lead stages to Meta or Google Ads when that is turned on in lead settings.

## What Claude can and cannot do

The server gives Claude a fixed list of 328 tools, all named under "Every tool and its job" below. It refuses a call to anything else. No tool runs another tool by name, takes code or a command, or passes a free-form request to an AI agent.

**Claude can, in your name:**

- **Send**
  - An email to one lead per call, from your own connected Gmail or Outlook, so they see it is from you.
  - WhatsApp, Messenger and Instagram messages, one lead per call, only to a lead who messaged you on that channel first.
  - Report emails to you, to one other address per request, or to people in your Kampalo workspace. Running a saved schedule now emails the recipients already saved on it.
  - A calendar invite for a meeting with one lead. Cancelling a meeting emails the guest.
  - Page addresses and sitemaps to Google, Bing and Yandex.
  - Follow-up sequences: Claude can create, edit and turn them on. An active sequence messages new leads from your lead forms and chats, and skips anyone who opted out.
- **Publish**
  - Create and edit Meta campaigns, ad sets and ads. New ones are always created paused, and turning them on is a separate change.
  - Pause or turn on Google Ads and Meta campaigns (turning one on starts spending), and change campaign budgets.
  - Approve a change proposed by a Kampalo agent, which then goes live. This covers only changes on this list and those the built-in jobs below propose. Any other proposal, such as a team or billing change, can be approved only in the Kampalo app.
  - Reply to Google reviews.
  - Make WordPress drafts, and change the search title, description and H1 of live WordPress pages.
- **Delete**
  - Leads, follow-up tasks, sequences and message templates; cancel meetings.
  - Meta campaigns, ad sets and ads.
  - Monthly budgets, alert and automation rules, and tracked competitor sites.
- **Set up**
  - Write and change message templates your team can reuse for leads. Saving one sends nothing.
  - Add and edit brands, and edit your own profile.
  - Get a sign-in link to connect a platform. You sign in yourself in the browser. Calendly is the exception: it is connected with a token you create there, which you can also enter in the Kampalo app.

**Claude cannot:**

- Buy, change or cancel a plan, or charge a card.
- Add, edit or remove team members, or change who can see what.
- Disconnect a platform, or delete a brand or its data.
- Send to a list of email addresses or phone numbers, or message, invite or enroll a lead who opted out. Claude adds leads one per call, and never messages them automatically.
- Hide or delete public comments, or publish Facebook or Instagram posts.
- Give a Kampalo agent a written task, change its limits, or let it act without approval.

These are done by you in the Kampalo app, where Kampalo offers them.

### What Kampalo's own agents can and cannot do

`agents_start_run` starts one of nine built-in jobs that run on Kampalo's servers: a daily account check, a weekly report, wasted ad spend, SEO opportunities, tired ads, replies to low reviews, website boards, lead follow-up, and page titles from keyword data. Claude picks the job by its key from `agents_list_skills`.

- **It can** read the brand's marketing data in Kampalo, and propose only these changes: a pause or budget change; keywords to track; a sitemap or page to submit to Google; a content idea or brief; a review reply; a report schedule or a board; a lead update, a follow-up task or a message to one lead; and a WordPress page's search title and description.
- **It cannot** connect accounts, see leads' names or contact details, touch billing or team access, or confirm its own proposals.
- **Its proposals wait** in `agents_list_approvals` until you approve them. The one exception is set by an admin in the Kampalo app, never by Claude: small pauses and budget changes may go live without approval, within set limits.

## Every tool and its job

"Read" tools change nothing. "Change" tools save, send, start or delete something, and follow "What needs your confirm" above. Your Kampalo role and plan apply to every call.

### Ads and budgets (68)

| Tool | Kind | Job |
| --- | --- | --- |
| `budgets_create` | Change | Create a monthly spend budget |
| `budgets_delete` | Change | Delete a spend budget |
| `budgets_get_pacing` | Read | Spend pacing against each monthly budget and the month-end forecast |
| `budgets_list` | Read | Monthly spend budgets for the active brand |
| `budgets_update` | Change | Change a monthly spend budget |
| `campaigns_set_status` | Change | Pause or enable a live campaign now and log it, so it can be undone |
| `creatives_get_analysis` | Read | Creative scores and winning patterns |
| `google_ads_get_campaigns` | Read | Google Ads per-campaign metrics for this account |
| `google_ads_get_customer_performance` | Read | Live performance for a Google Ads customer |
| `google_ads_get_customer_stats` | Read | Stats for a Google Ads customer over a date range |
| `google_ads_get_dashboard_section` | Read | One Google Ads dashboard section (for example overview, geographic, devices, keywords) |
| `google_ads_get_fatigue` | Read | Google Ads campaign fatigue: CTR/CPA/ROAS decay vs the prior equal window |
| `google_ads_get_overall_stats` | Read | Google Ads totals across selected accounts |
| `google_ads_get_search_terms` | Read | Search terms that triggered ads |
| `google_ads_get_summary` | Read | Google Ads rolled-up totals for this account |
| `google_ads_get_trends` | Read | Google Ads spend/clicks/conversion trends for this account |
| `google_ads_list_customers` | Read | Google Ads customer accounts for this brand with stats |
| `google_ads_pause_campaign` | Change | Pause a live Google Ads campaign right away, without a proposal to review |
| `meta_activate_campaign` | Change | Turn a Meta campaign on (starts spending) |
| `meta_ads_get_campaigns` | Read | Meta Ads per-campaign metrics for this account |
| `meta_ads_get_fatigue` | Read | Meta ads/creative fatigue: frequency plus CTR/CPA/ROAS decay vs the prior window |
| `meta_ads_get_summary` | Read | Meta Ads rolled-up totals for this account |
| `meta_create_ad` | Change | Create a Meta ad, always paused, from an existing creative_id or a creative object |
| `meta_create_adset` | Change | Create a Meta ad set, always paused |
| `meta_create_campaign` | Change | Create a Meta campaign |
| `meta_delete_ad` | Change | Delete a Meta ad |
| `meta_delete_adset` | Change | Delete a Meta ad set |
| `meta_delete_campaign` | Change | Delete a Meta campaign |
| `meta_get_account_analytics` | Read | Meta analytics for an account, campaign, ad set or ad |
| `meta_get_account_insights` | Read | Meta account insights with breakdowns |
| `meta_get_account_overview` | Read | Overview of one Meta ad account |
| `meta_get_adsets_insights` | Read | Meta ad sets with nested insights |
| `meta_get_campaign` | Read | One Meta campaign |
| `meta_get_campaign_creatives` | Read | Ads and creative assets for a Meta campaign |
| `meta_get_campaign_details` | Read | One Meta campaign with stats |
| `meta_get_campaign_stats` | Read | Meta campaign stats over time |
| `meta_get_campaigns_insights` | Read | Meta campaigns with nested insights |
| `meta_get_detailed_analytics` | Read | Meta insights with breakdowns |
| `meta_get_geographic` | Read | Meta results by country/region |
| `meta_get_insights_summary` | Read | Meta insights summary for an account |
| `meta_get_overall_stats` | Read | Meta totals across selected accounts |
| `meta_get_top_spend_ad` | Read | The Meta ad with the highest spend |
| `meta_get_top_spend_campaigns` | Read | Meta campaigns ranked by spend |
| `meta_insights_compare_platforms` | Read | Google vs Meta ads comparison for this account |
| `meta_insights_get_anomalies` | Read | Unusual daily changes |
| `meta_insights_get_budget_pacing` | Read | This month's ad spend pacing |
| `meta_insights_get_creatives` | Read | Creative analysis for Meta |
| `meta_insights_get_fatigue` | Read | Fatigue across Google Ads, Meta ads, and Shopify stores in one payload |
| `meta_insights_get_overview` | Read | Account overview for insights context |
| `meta_list_ad_accounts` | Read | Meta ad accounts with stats |
| `meta_list_ads` | Read | Ads in a Meta ad account |
| `meta_list_adsets` | Read | Ad sets in a Meta ad account |
| `meta_list_campaigns` | Read | Campaigns in a Meta ad account |
| `meta_pause_campaign` | Change | Pause a live Meta campaign right away, without a proposal to review |
| `meta_update_ad` | Change | Change a Meta ad |
| `meta_update_adset` | Change | Change a Meta ad set |
| `meta_update_campaign` | Change | Change a Meta campaign (name, status, budgets) |
| `tiktok_get_advertiser` | Read | TikTok advertiser details |
| `tiktok_get_analytics` | Read | TikTok reporting |
| `tiktok_get_campaign` | Read | One TikTok campaign |
| `tiktok_get_top_spend_ad` | Read | The TikTok ad with the highest spend |
| `tiktok_list_adgroup_ads` | Read | TikTok ads in one ad group |
| `tiktok_list_adgroups` | Read | TikTok ad groups |
| `tiktok_list_ads` | Read | TikTok ads |
| `tiktok_list_business_centers` | Read | TikTok Business Centers |
| `tiktok_list_campaign_adgroups` | Read | TikTok ad groups in one campaign |
| `tiktok_list_campaigns` | Read | TikTok campaigns |
| `tiktok_list_connections` | Read | TikTok Ads connections |

### SEO (83)

| Tool | Kind | Job |
| --- | --- | --- |
| `lighthouse_get_audit` | Read | One past Lighthouse audit |
| `lighthouse_get_overview` | Read | Lighthouse scores overview |
| `lighthouse_list_history` | Read | Past Lighthouse audits |
| `lighthouse_run_audit` | Change | Run a Lighthouse audit on one URL |
| `search_console_get_analytics` | Read | Search performance rows |
| `search_console_get_insights` | Read | Search Console insights: winners, losers and opportunities |
| `search_console_get_overview` | Read | Search Console connection status and properties |
| `search_console_inspect_url` | Change | Ask Google how it indexes one URL (coverage, canonical, mobile, rich results) |
| `search_console_list_sitemaps` | Read | Sitemaps submitted for a property |
| `search_console_list_sites` | Read | Search Console properties |
| `search_console_submit_sitemap` | Change | Submit a sitemap URL (feedpath) to Google for a property |
| `search_get_action_plan` | Read | Ranked SEO action plan |
| `search_get_ai_visibility` | Read | AI search visibility |
| `search_get_competitor_changes` | Read | Recent changes on tracked competitor websites: new pages, removed pages, changed titles and H1s |
| `search_get_competitors` | Read | SEO competitors for a property |
| `search_get_keyword_gap` | Read | Keywords tracked competitors have pages for, compared with your exact Search Console position |
| `search_get_lighthouse` | Read | Lighthouse scores and CWV for this account |
| `search_get_local` | Read | Local SEO from Google Business Profile |
| `search_get_metrics` | Read | Search Console site metrics for this account |
| `search_get_page_metadata` | Read | On-page SEO metadata issues for this account |
| `search_get_paid_organic` | Read | Google Ads search terms overlapping Search Console queries (paid vs organic) |
| `search_get_top_queries` | Read | Top Search Console queries for this account |
| `seo_add_competitor_site` | Change | Track a competitor website |
| `seo_audit_competitor_site` | Change | Audit a competitor website now |
| `seo_compare_competitor` | Read | Compare your site with a competitor (speed and SEO) |
| `seo_delete_competitor_site` | Change | Stop tracking a competitor website |
| `seo_get_lighthouse_batch` | Read | Results of a batch Lighthouse audit |
| `seo_get_overview` | Read | SEO overview across properties |
| `seo_get_suite_run` | Read | Results of an SEO suite run |
| `seo_intel_add_keywords` | Change | Add up to 50 keywords to track |
| `seo_intel_cluster_to_idea` | Change | Turn a keyword cluster into a content idea |
| `seo_intel_crawl_now` | Change | Crawl one tracked site now: the property's own or a tracked competitor |
| `seo_intel_create_ai_prompt` | Change | Add an AI visibility question |
| `seo_intel_discover_competitors` | Change | Find SEO competitors from the keyword list |
| `seo_intel_get_ad_library` | Read | Competitor ads saved from ad libraries |
| `seo_intel_get_ai_answer` | Read | One stored AI answer with brand mentions marked |
| `seo_intel_get_ai_share_of_voice` | Read | Brand share of voice in saved AI assistant answers |
| `seo_intel_get_ai_visibility` | Read | How often AI assistants mention the brand for tracked questions |
| `seo_intel_get_authority` | Read | Authority and referring domains vs competitors |
| `seo_intel_get_brand_entity` | Read | The brand's Wikidata entity and whether the site matches it |
| `seo_intel_get_field_speed` | Read | Real-user Core Web Vitals for the site and competitors |
| `seo_intel_get_keyword_history` | Read | Rank and impression history for one keyword |
| `seo_intel_get_link_gap` | Read | Pages linking to competitors but not to you |
| `seo_intel_get_rank_checks` | Read | Automatic rank check status |
| `seo_intel_get_render_check` | Read | Rendered vs raw HTML, accessibility and HTML errors on key pages |
| `seo_intel_get_search_box_ideas` | Read | Search box autocomplete ideas |
| `seo_intel_get_search_health` | Read | Indexing and search health issues |
| `seo_intel_get_search_trends` | Read | Google Trends for main keywords and rising searches |
| `seo_intel_get_site_structure` | Read | Internal links, structured data and AI crawler access from the crawl |
| `seo_intel_get_this_week` | Read | Where to start: setup checklist and up to five ranked SEO actions |
| `seo_intel_indexnow` | Change | IndexNow: action=enable creates a key, verify checks the key file, submit sends all pages to Bing/Yandex |
| `seo_intel_inspect_page` | Read | Everything Kampalo knows about one page URL |
| `seo_intel_list_ai_prompts` | Read | Questions used for AI visibility checks |
| `seo_intel_list_backlinks` | Read | Backlinks from Bing, monitoring and uploads |
| `seo_intel_list_clusters` | Read | Keyword topic clusters and suggested pages |
| `seo_intel_list_competitor_suggestions` | Read | Suggested SEO competitors |
| `seo_intel_list_gaps` | Read | Keywords competitors rank for and you do not |
| `seo_intel_list_keywords` | Read | Tracked keyword universe |
| `seo_intel_list_serp_captures` | Read | Google results pages captured with the browser extension |
| `seo_intel_list_site_pages` | Read | Crawled pages of one tracked site: URL, title, H1, meta description and word count |
| `seo_intel_list_sites` | Read | The property's own site and its tracked competitors: host, crawl status, page counts and recent changes |
| `seo_intel_monitor_backlink` | Change | Monitor a backlink: KampaloBot checks source_url keeps linking to target_url |
| `seo_intel_recheck_backlink` | Change | Recheck a monitored backlink now |
| `seo_intel_refresh_ai_visibility` | Change | Ask the AI visibility questions now (once a day) |
| `seo_intel_refresh_keywords` | Change | Rebuild the keyword universe from Search Console and Keyword Planner |
| `seo_intel_review_competitor` | Change | Confirm or ignore a suggested competitor |
| `seo_intel_run_rank_check` | Change | Run a rank check now (once a day) |
| `seo_intel_run_render_check` | Change | Rerun the render check |
| `seo_intel_run_search_box_ideas` | Change | Collect search box ideas again (once a day) |
| `seo_intel_suggest_snippet` | Change | AI title and description suggestion for a page listed in search health |
| `seo_intel_update_keyword` | Change | Mark a keyword as priority, or change status (active / excluded) |
| `seo_intel_update_link_gap` | Change | Set a link gap page's outreach status or notes |
| `seo_intel_write_ai_prompts` | Change | Write keyword questions automatically |
| `seo_list_competitor_sites` | Read | Competitor websites tracked |
| `seo_list_domains` | Read | Domains and their SEO status |
| `seo_list_keyword_ideas` | Read | Keyword Planner ideas saved for a site |
| `seo_list_lighthouse_batches` | Read | Batch Lighthouse audits |
| `seo_list_suite_runs` | Read | Full SEO suite runs |
| `seo_research_keywords` | Change | Keyword Planner research from seed keywords, a URL or Search Console queries |
| `seo_run_lighthouse_batch` | Change | Lighthouse many URLs at once |
| `seo_run_suite` | Change | Run the full SEO suite: metadata, batch Lighthouse and off-page checks |
| `website_report_get` | Read | The latest free website report |
| `website_report_start` | Change | Start a free website report for a URL |

### Analytics (23)

| Tool | Kind | Job |
| --- | --- | --- |
| `ai_compare_platforms` | Read | Google Ads vs Meta Ads comparison |
| `ai_get_dashboard` | Read | AI analytics dashboard data |
| `ai_get_insights` | Read | AI insights and recommendations |
| `ai_get_trends` | Read | Trend analysis for campaigns or ads |
| `analytics_get_ai_referrals` | Read | GA4 AI / AEO referrals: ChatGPT, Perplexity, Gemini, and similar assistant traffic |
| `analytics_get_bigquery_channels` | Read | Unsampled GA4 sessions, purchases and revenue by session source/medium or campaign, from the BigQuery export |
| `analytics_get_checkout_funnel` | Read | GA4 add-to-cart, checkout, purchase funnel and item revenue |
| `analytics_get_engagement` | Read | GA4 engagement |
| `analytics_get_ga4_metrics` | Read | GA4 traffic and conversions for this account |
| `analytics_get_home` | Read | GA4 home report |
| `analytics_get_intelligent_home` | Read | GA4 home report with highlights |
| `analytics_get_online_sales` | Read | GA4 online sales drivers |
| `analytics_get_organic_roi` | Read | Join Search Console landing pages with GA4 sessions, conversions, and revenue |
| `analytics_get_overview` | Read | GA4 connection status and summary |
| `analytics_get_paid_organic` | Read | Google Ads search terms vs Search Console queries |
| `analytics_get_realtime` | Read | GA4 realtime users |
| `analytics_get_realtime_dashboard` | Read | GA4 realtime dashboard |
| `analytics_get_traffic_sources` | Read | GA4 traffic sources |
| `analytics_list_properties` | Read | GA4 properties |
| `analytics_run_report` | Read | Custom GA4 report |
| `clarity_get_insights` | Read | Clarity UX insights: rage clicks, dead clicks, scroll depth |
| `clarity_get_page_metrics` | Read | Per-page Clarity UX metrics |
| `clarity_list_projects` | Read | Microsoft Clarity projects |

### Shopify and profit (15)

| Tool | Kind | Job |
| --- | --- | --- |
| `profit_get_contribution` | Read | Contribution margin: revenue minus ad spend, product cost and overhead |
| `profit_get_cost_settings` | Read | Profit settings: monthly overhead and currency |
| `profit_get_ltv` | Read | Customer lifetime value and LTV:CAC for a window in days (for example 90) |
| `profit_update_cost_settings` | Change | Set the costs used for contribution margin |
| `shopify_get_ltv` | Read | Customer lifetime value from Shopify orders |
| `shopify_get_overall_stats` | Read | Shopify totals and marketing events for the brand |
| `shopify_get_overview` | Read | Shopify store revenue, orders, AOV, UTM channel mix, top products, and blended MER versus ads spend |
| `shopify_get_store` | Read | One Shopify store |
| `shopify_get_store_analytics` | Read | Store sales analytics |
| `shopify_get_store_dashboard` | Read | Store dashboard |
| `shopify_get_sync_status` | Read | Store sync status |
| `shopify_list_customers` | Read | Store customers |
| `shopify_list_orders` | Read | Store orders |
| `shopify_list_products` | Read | Store products |
| `shopify_list_stores` | Read | Connected Shopify stores |

### Content, social and reviews (36)

| Tool | Kind | Job |
| --- | --- | --- |
| `business_profile_draft_reply` | Change | Draft an AI reply to a review (not posted) |
| `business_profile_get_summary` | Read | Business Profile views, calls, directions and review summary |
| `business_profile_list_locations` | Read | Business Profile locations |
| `business_profile_list_reviews` | Read | Reviews |
| `business_profile_post_reply` | Change | Publish a reply to a review on Google |
| `business_profile_sync` | Change | Re-sync Business Profile data |
| `content_create_idea` | Change | Add a content idea for a search query, optionally with the page URL that should rank |
| `content_create_report` | Change | Start a content report |
| `content_generate_brief` | Change | Start an AI-written brief in the background |
| `content_get_brief_run` | Read | Status of an AI brief run |
| `content_get_report` | Read | One content report |
| `content_list_audits` | Read | Content audits |
| `content_list_ideas` | Read | Content ideas for a site |
| `content_list_reports` | Read | Content performance reports |
| `content_publish_idea` | Change | Finalize the latest brief and mark the content idea published |
| `content_refresh_ideas` | Change | Find new content ideas from search data |
| `content_save_brief` | Change | Save a content brief (text) for an idea as a draft |
| `content_update_idea` | Change | Change a content idea's status or published URL |
| `meta_organic_analyze_comments` | Read | Score comment text for toxicity (does not hide anything) |
| `meta_organic_get_ig_insights` | Read | Instagram organic account insights (reach/views/interactions) |
| `meta_organic_get_ig_media` | Read | Recent Instagram media with engagement and insights |
| `meta_organic_get_ig_post` | Read | One Instagram post |
| `meta_organic_get_ig_post_insights` | Read | Insights for one Instagram post |
| `meta_organic_get_overview` | Read | Facebook Pages and linked Instagram accounts for organic insights |
| `meta_organic_get_page_insights` | Read | Facebook Page organic insights (reach/views/engagement/follows) |
| `meta_organic_get_page_posts` | Read | Recent Facebook Page posts with engagement |
| `meta_organic_get_post` | Read | One Facebook post |
| `meta_organic_get_post_insights` | Read | Insights for one Facebook post |
| `meta_organic_list_instagram` | Read | Instagram accounts |
| `meta_organic_list_pages` | Read | Facebook Pages with organic insights |
| `meta_organic_sync` | Change | Re-sync Facebook Page and Instagram data |
| `wordpress_get_site` | Read | The brand's connected WordPress sites (a brand can have several) |
| `wordpress_list_pages` | Read | Published pages and posts of a WordPress site with their search title, meta description and H1 |
| `wordpress_send_draft` | Change | Make a WordPress draft from a content idea's brief |
| `wordpress_update_page` | Change | Change the search title, meta description and H1 (the page title) of a live WordPress page |
| `wordpress_update_page_seo` | Change | Change the search title, meta description and H1 of a live WordPress page by its address, on whichever connected site it is |

### Pauses, rules and agents (21)

| Tool | Kind | Job |
| --- | --- | --- |
| `agents_approve` | Change | Approve one proposed change and apply it at once, for example pausing a live campaign |
| `agents_get_run` | Read | One agent run with its findings and tool calls |
| `agents_list_approvals` | Read | Changes agents proposed that wait for a decision, in two groups: campaign (pauses and budgets) and request (everything else) |
| `agents_list_runs` | Read | Recent agent runs with their summaries |
| `agents_list_skills` | Read | Jobs Kampalo agents know how to do |
| `agents_reject` | Change | Reject a proposed change |
| `agents_start_run` | Change | Start one of Kampalo's built-in agent jobs for the active brand |
| `automate_confirm_action` | Change | Execute a pending pause or budget proposal (writes to Google or Meta) |
| `automate_delete_alert_rule` | Change | Delete an ads alert rule |
| `automate_delete_automation_rule` | Change | Delete an automation rule |
| `automate_delete_seo_alert_rule` | Change | Delete a SEO/AEO alert rule |
| `automate_dismiss_action` | Change | Dismiss a pending pause proposal at once, without pausing |
| `automate_list_actions` | Read | List recent Kampalo pause proposals and executions for the active client |
| `automate_list_alert_rules` | Read | List ads performance alert rules (ROAS/CPA/spend pace) |
| `automate_list_automation_rules` | Read | List ROAS-below-N-days pause automation rules |
| `automate_list_seo_alert_rules` | Read | List Search Console / AI-referral alert rules |
| `automate_propose_budget` | Change | Create a pending daily-budget change for a selected Google/Meta campaign |
| `automate_propose_pause` | Change | Create a pending pause proposal for a selected Google/Meta campaign |
| `automate_upsert_alert_rule` | Change | Create or update an ads alert rule, saved at once with no preview |
| `automate_upsert_automation_rule` | Change | Create or update a deterministic ROAS pause rule |
| `automate_upsert_seo_alert_rule` | Change | Create or update a SEO/AEO alert rule, saved at once with no preview |

### Reports (8)

| Tool | Kind | Job |
| --- | --- | --- |
| `automate_email_report` | Change | Generate a Kampalo performance report PDF and email it to one person |
| `automate_generate_report` | Read | Build a Kampalo performance report JSON from synced DB (no PDF) |
| `reports_create_schedule` | Change | Schedule a recurring report |
| `reports_list_schedules` | Read | Scheduled reports |
| `reports_list_templates` | Read | Built-in report templates |
| `reports_preview` | Read | Report data as JSON without exporting a file |
| `reports_run_schedule` | Change | Run a scheduled report now |
| `reports_update_schedule` | Change | Change a scheduled report (same fields as when it was created) |

### Leads and messages (37)

| Tool | Kind | Job |
| --- | --- | --- |
| `conversations_create_sequence` | Change | Create a follow-up sequence |
| `conversations_create_template` | Change | Save a message template the team can reuse for any lead |
| `conversations_delete_sequence` | Change | Delete a sequence |
| `conversations_delete_template` | Change | Delete a message template |
| `conversations_get_lead` | Read | Messages with a lead on every channel, what can be sent now, and active sequences |
| `conversations_get_meta` | Read | Messenger and Instagram messaging status |
| `conversations_get_whatsapp` | Read | WhatsApp number and message templates |
| `conversations_list_mailboxes` | Read | Gmail and Outlook mailboxes |
| `conversations_list_sequences` | Read | Automatic follow-up sequences and steps |
| `conversations_list_templates` | Read | Message templates the team reuses for leads |
| `conversations_send` | Change | Send one message to one lead, from your own connected mailbox or business number, so they see who it is from |
| `conversations_stop_sequence` | Change | Stop a running sequence for one lead |
| `conversations_update_sequence` | Change | Change a sequence |
| `conversations_update_template` | Change | Change a message template |
| `leads_create` | Change | Add one lead |
| `leads_create_task` | Change | Add a follow-up task |
| `leads_delete` | Change | Erase a lead and its answers for good |
| `leads_delete_many` | Change | Erase several leads for good |
| `leads_delete_task` | Change | Remove a follow-up task |
| `leads_export` | Read | Leads as CSV text, with the same filters as the leads list |
| `leads_get` | Read | One lead with its answers, tasks and conversions sent |
| `leads_get_activity` | Read | What happened to a lead and who did it |
| `leads_get_status` | Read | Whether lead collection works: Pages, forms, webhook |
| `leads_get_summary` | Read | Leads per stage and platform, and speed to first response |
| `leads_list` | Read | Leads from Meta and Google lead forms and leads added by hand, newest first, with search and filters |
| `leads_list_stages` | Read | Lead stages, in order |
| `leads_list_tasks` | Read | Open follow-up tasks |
| `leads_list_team` | Read | People who can own leads and tasks |
| `leads_move` | Change | Move several leads to a stage |
| `leads_reroute` | Change | Run the branch rules again on open leads without a branch, or on every open lead with all=true |
| `leads_sync` | Change | Subscribe Pages again and read the last 90 days of Meta leads |
| `leads_update` | Change | Change a lead: stage, notes, owner, branch or location (only the fields you send change) |
| `leads_update_task` | Change | Change or finish a follow-up task |
| `meetings_book` | Change | Book a meeting with a lead in the user's Google Calendar |
| `meetings_cancel` | Change | Cancel a meeting booked from Kampalo |
| `meetings_get_lead` | Read | Meetings with a lead, whether the user can book one, and their Calendly link for this lead |
| `meetings_list_calendars` | Read | Google Calendar and Calendly accounts of the team |

### Brands and connections (20)

| Tool | Kind | Job |
| --- | --- | --- |
| `account_get_profile` | Read | The signed-in user's profile |
| `account_update_profile` | Change | Change the signed-in user's profile |
| `brands_create` | Change | Add a brand to the agency |
| `brands_get` | Read | One brand's details |
| `brands_list` | Read | Every brand the user can open |
| `brands_update` | Change | Change a brand (only the fields you send change) |
| `connect_bigquery` | Read | Allow reading the GA4 BigQuery export; returns a sign-in link |
| `connect_bing` | Read | Connect Bing with a Microsoft sign-in; returns a sign-in link |
| `connect_calendly` | Change | Connect the user's own Calendly account |
| `connect_google_ads` | Read | Connect Google Ads; returns a sign-in link |
| `connect_google_analytics` | Read | Connect GA4; returns a sign-in link |
| `connect_google_calendar` | Read | Connect the user's own Google Calendar; returns a sign-in link |
| `connect_google_indexing` | Read | Allow the Google Indexing API; returns a sign-in link |
| `connect_mailbox` | Read | Connect the user's own mailbox; returns a sign-in link |
| `connect_meta` | Read | Connect Meta; returns a sign-in link |
| `connect_search_console` | Read | Connect Search Console; returns a sign-in link |
| `connect_shopify` | Read | Connect a Shopify store; returns a sign-in link |
| `connect_slack` | Read | Connect Slack; returns a sign-in link |
| `connect_tiktok` | Read | Connect TikTok Ads; returns a sign-in link |
| `connect_wordpress` | Read | Connect a WordPress site: the person approves Kampalo on their own site; returns a sign-in link |

### Workspace (17)

| Tool | Kind | Job |
| --- | --- | --- |
| `google_sync_account` | Change | Queue a sync for one Google product: google_ads (default), search_console or google_analytics |
| `notifications_get_unread_count` | Read | Unread notification count |
| `notifications_list` | Read | In-app notifications |
| `overview_get_account` | Read | Connected Google/Meta/SEO resource counts for this account |
| `plan_get_current` | Read | The workspace's current subscription |
| `plan_get_usage` | Read | Usage against plan limits |
| `workspace_check_integrations` | Read | Detailed connection health for Google and Meta, including reconnect needs |
| `workspace_get_dashboard` | Read | Dashboard overview: connected platforms and a campaign summary for the active brand |
| `workspace_get_overall_stats` | Read | Combined Google + Meta totals (spend, revenue, ROAS, conversions) |
| `workspace_get_overall_trends` | Read | Daily Google Ads and Meta trends for the selected campaigns |
| `workspace_get_platform_performance` | Read | Campaign performance for one platform (google or meta) from synced data |
| `workspace_get_sync_job` | Read | One sync job in detail |
| `workspace_list_campaigns` | Read | Google and Meta campaigns with performance stats from synced data |
| `workspace_list_connections` | Read | Google and Meta connections for the active brand |
| `workspace_list_integrations` | Read | Which platforms (Google, Meta) are connected for this account |
| `workspace_list_sync_jobs` | Read | Recent data sync jobs and their status |
| `workspace_refresh_all_accounts` | Change | Re-sync every connected ad account for the active brand |

## Changes

- **0.6.13:** Claude now gets a fixed list of tools, each named above with its job. The tools that found and ran other tools by name are gone, and so are free-form requests to Kai and to Kampalo agents. Billing, team access, disconnecting platforms, boards and comment moderation are only in the Kampalo app.
- **0.6.12:** no tool takes a list of email addresses or phone numbers: lead import and Meta conversion events are no longer tools, and leads are added one per call.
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
