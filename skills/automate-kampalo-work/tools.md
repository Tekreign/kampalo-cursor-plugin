# Action tools

Server id: `kampalo`. Every tool keeps the signed-in user's role and plan limits. Each tool's own schema is the authority on its arguments. `client_id` is optional everywhere.

## Pause and budget proposals

Platform is `google_ads` or `meta_ads`. Take the ids from `google_ads_get_campaigns` or `meta_ads_get_campaigns`.

| Tool | Notes |
| --- | --- |
| `automate_list_actions` | Recent proposals and changes |
| `automate_propose_pause` | `campaign_id`, `platform`, optional `reason`, `google_customer_id`, `meta_ad_account_id` |
| `automate_propose_budget` | As above plus `to_amount`: the new daily budget in account currency, within 20% of the current one |
| `automate_confirm_action` | `action_id`, `confirm=true`. Applies it at Google or Meta |
| `automate_dismiss_action` | `action_id` |

## Alerts and ROAS rules (admin)

Rule platforms are `all`, `google` or `meta`. Leave out `rule_id` to create a rule.

| Tool | Notes |
| --- | --- |
| `automate_list_alert_rules`, `automate_upsert_alert_rule`, `automate_delete_alert_rule` | Metrics `roas`, `cpa`, `spend_pace`; operators `lt`, `lte`, `gt`, `gte`. Notify only |
| `automate_list_seo_alert_rules`, `automate_upsert_seo_alert_rule`, `automate_delete_seo_alert_rule` | Metrics `gsc_position`, `gsc_ctr`, `gsc_clicks`, `ai_sessions`. Notify only. Pro, Agency, or Solo with the SEO add-on |
| `automate_list_automation_rules`, `automate_upsert_automation_rule`, `automate_delete_automation_rule` | Pauses when ROAS stays low: `roas_threshold`, `consecutive_days`, `min_spend`, `confirm_live` |

## Campaigns

| Tool | Notes |
| --- | --- |
| `campaigns_set_status` | Pause or enable now; can be undone. Enabling starts spending |
| `meta_create_campaign`, `meta_create_adset`, `meta_create_ad` | New Meta campaigns are paused unless `status` says otherwise |
| `meta_update_campaign`, `meta_update_adset`, `meta_update_ad` | Edit. Budgets in minor units |
| `meta_delete_campaign`, `meta_delete_adset`, `meta_delete_ad` | Cannot be undone |
| `budgets_create`, `budgets_update`, `budgets_delete` | Monthly budget targets in Kampalo; these do not change ad platforms |

There is no tool to create Google Ads or TikTok campaigns.

## Agents and approvals (Pro or Agency)

| Tool | Notes |
| --- | --- |
| `agents_list_skills`, `agents_start_run` | Start on a `skill`, or a `goal` in plain words |
| `agents_list_runs`, `agents_get_run` | Findings and tool calls |
| `agents_list_approvals`, `agents_approve`, `agents_reject` | Kind is `campaign` or `request` |
| `agents_undo_action` | Undo a pause, enable or budget change |
| `agents_list_memory`, `agents_add_memory`, `agents_delete_memory` | Save only what the user said |
| `agents_get_policy`, `agents_update_policy` | Admin. Turn agents on or off and set limits |

## Reports and boards

| Tool | Notes |
| --- | --- |
| `automate_generate_report` | Report data as JSON |
| `automate_email_report` | PDF by email, to the user by default. Other recipients need `confirm=true` |
| `reports_list_templates`, `reports_list_options`, `reports_preview` | What a report can contain |
| `reports_create_schedule`, `reports_update_schedule`, `reports_run_schedule` | Daily, weekly or monthly |
| `boards_suggest`, `boards_create`, `boards_share`, `boards_unshare` | `boards_share` makes a public link |

## Connections, brands and team

| Tool | Notes |
| --- | --- |
| `connect_google_ads`, `connect_google_analytics`, `connect_search_console`, `connect_meta`, `connect_tiktok`, `connect_shopify`, `connect_bing`, `connect_slack`, `connect_mailbox` | Return a sign-in link for the user to open |
| `workspace_refresh_all_accounts` | Re-sync ad accounts |
| `brands_list`, `brands_create`, `brands_update` | Agency brands |
| `team_list`, `team_update`, `team_add_brand_access` | People, roles and brand access |
| `plan_get_current`, `plan_get_usage`, `plan_check_feature` | Plan and limits |
