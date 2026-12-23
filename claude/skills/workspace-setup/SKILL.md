---
name: workspace-setup
description: Set up and maintain a Kampalo workspace. Use when the user wants to connect or reconnect Google Ads, GA4, Search Console, Meta, TikTok, Shopify, Bing, Slack or a mailbox, fix missing or old data, add a brand, or set monthly spend targets.
---

# Workspace setup

Use the Kampalo MCP tools (`kampalo`). If Kampalo isn't connected, ask the user to connect it and sign in. If a tool returns an error or `upgrade_required`, say so.

The signed-in account or personal key already identifies the user. Do not ask for or pass `user_id` / `user_email`. Pass `client_id` only when the user names a brand (`brands_list`).

If a tool named here is not in your tool list, it is not available in Claude: say so and point the user to that page in Kampalo.

## Start

Call `workspace_check_integrations` and `overview_get_account` to see what is connected and what needs reconnecting. Check `plan_get_usage` before adding a brand or connection.

## Tools

| User wants | Tools |
| --- | --- |
| A platform connected | `connect_google_ads`, `connect_google_analytics`, `connect_search_console`, `connect_meta`, `connect_tiktok`, `connect_shopify` (`shop`: the store's myshopify domain), `connect_bing`, `connect_slack`, `connect_mailbox` (`provider`: `gmail` or `outlook`) |
| Page and Instagram insights | `connect_meta` with `product=meta_organic` |
| Connected ad accounts | `google_ads_list_customers`, `meta_list_ad_accounts`. Choose which are reported in the Kampalo app. |
| Missing or old data | `workspace_list_sync_jobs`, then `workspace_refresh_all_accounts` |
| Brands | `brands_list`, `brands_create`, `brands_update` |
| Monthly spend targets | `budgets_list`, `budgets_create`, `budgets_update`, `budgets_get_pacing` |

## Setting up a new brand

1. `brands_create`, then use its id as `client_id` for the next steps.
2. Connect its platforms. Each `connect_*` tool returns a sign-in link to open in the browser where the user uses Kampalo. Nothing is connected until they finish there.
3. Check with `workspace_check_integrations`, then ask the user to choose the accounts to report on in the Kampalo app.
4. Set monthly targets.

## Rules

1. Changes return a preview until `confirm=true`. Show it and wait for a yes. Most connect tools only return a link.
2. **Never ask for a password, API key or token in chat.** Send the user to Kampalo's settings to add a person or a key.
3. Disconnecting a platform, removing a brand, and team roles and access are only in the Kampalo app. To fix a broken login, reconnect.
4. Monthly targets only track spend in Kampalo. They do not cap or change budgets at Google or Meta.
5. Adding brands or connections can use up the account's limits. Do not buy add-ons or change the plan unless asked.

## Answer

Say what is connected, what still needs the user, and the next step. Show a sign-in link as a link, and do not say the platform is connected until a check confirms it.
