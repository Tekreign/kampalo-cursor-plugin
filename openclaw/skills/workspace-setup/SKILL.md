---
name: workspace-setup
description: Set up and maintain a Kampalo workspace. Use when the user wants to connect, reconnect or disconnect Google Ads, GA4, Search Console, Meta, TikTok, Shopify, Bing, Slack or a mailbox, fix missing or old data, choose which accounts are reported, add a brand, manage team roles and access, or set monthly spend targets.
---

# Workspace setup

Use the Kampalo MCP tools (`kampalo`). If Kampalo isn't connected, ask the user to connect it and sign in. If a tool returns an error or `upgrade_required`, say so.

The signed-in account or personal key already identifies the user. Do not ask for or pass `user_id` / `user_email`. Pass `client_id` only when the user names a brand (`brands_list`).

If a tool named here is not in your tool list, run it by name through `kampalo_run_read_tool` or `kampalo_run_write_tool`; `kampalo_find_tools` shows its arguments.

## Start

Call `workspace_check_integrations` and `overview_get_account` to see what is connected and what needs reconnecting. Check `plan_get_usage` before adding a brand, person or connection.

## Tools

| User wants | Tools |
| --- | --- |
| A platform connected | `connect_google_ads`, `connect_google_analytics`, `connect_search_console`, `connect_meta`, `connect_tiktok`, `connect_shopify` (`shop`: the store's myshopify domain), `connect_bing`, `connect_slack`, `connect_mailbox` (`provider`: `gmail` or `outlook`) |
| Page and Instagram insights | `connect_meta` with `product=meta_organic` |
| Accounts chosen for reporting | `google_ads_list_customers`, `google_ads_bulk_select`; `meta_list_ad_accounts_with_campaigns`, `meta_bulk_select` |
| Missing or old data | `workspace_list_sync_jobs`, then `workspace_refresh_all_accounts` |
| Brands | `brands_list`, `brands_create`, `brands_update`, `brands_deactivate` |
| People and roles | `team_list`, `team_get`, `team_update` |
| Which brands a person can open | `team_list_brand_access`, `team_add_brand_access`, `team_remove_brand_access` |
| Which accounts a person works on | `brands_list_ad_accounts`, `team_assign_ad_account`, `team_assign_many` |
| Monthly spend targets | `budgets_list`, `budgets_create`, `budgets_update`, `budgets_get_pacing` |
| Slack alerts | `slack_get_connection`, `slack_send_test` |

## Setting up a new brand

1. `brands_create`, then use its id as `client_id` for the next steps.
2. Connect its platforms. Each `connect_*` tool returns a sign-in link to open in the browser where the user uses Kampalo. Nothing is connected until they finish there.
3. Check with `workspace_check_integrations`, then choose the accounts to report on.
4. Give people access, then set monthly targets.

## Rules

1. Changes return a preview until `confirm=true`. Show it and wait for a yes. Most connect tools only return a link.
2. **Never ask for a password, API key or token in chat.** Send the user to Kampalo's settings to add a person or a key; do not use `team_create`, which needs a password.
3. **Say what a disconnect deletes before running it.** `disconnect_google_ads`, `disconnect_google_analytics`, `disconnect_search_console` and every `*_and_delete` tool delete the synced data. `disconnect_meta` and `disconnect_shopify` keep it. To fix a broken login, reconnect; do not disconnect.
4. Prefer `brands_deactivate`, which keeps the data. `brands_purge` erases a brand, its users and all its data for good: use it only when the user asks for that brand by name and confirms the loss.
5. Name the person and the new role before changing access. Give the lowest role that does the job. `team_delete` is permanent.
6. `team_set_brand_assignments` replaces everything a person has in that brand. To add one item use the assign tools.
7. Monthly targets only track spend in Kampalo. They do not cap or change budgets at Google or Meta.
8. Adding brands or connections can use up plan limits. Do not buy add-ons or change the plan unless asked.

## Answer

Say what is connected, what still needs the user, and the next step. Show a sign-in link as a link, and do not say the platform is connected until a check confirms it.
