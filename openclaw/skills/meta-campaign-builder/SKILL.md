---
name: meta-campaign-builder
description: Create and edit Facebook and Instagram ad campaigns, ad sets and ads through Kampalo, paused until the user approves them. Use when the user wants to build, launch, duplicate or change a Meta campaign, set its audience or ad set budget, attach a creative, or check the Meta pixel.
---

# Meta campaign builder

Use the Kampalo MCP tools (`kampalo`). If Kampalo isn't connected, ask the user to connect it and sign in. If a tool returns an error or `upgrade_required`, say so. Never say something was created unless the tool returned its id.

The signed-in account or personal key already identifies the user. Do not ask for or pass `user_id` / `user_email`. Pass `client_id` only when the user names a brand (`brands_list`).

If a tool named here is not in your tool list, run it by name through `kampalo_run_read_tool` or `kampalo_run_write_tool`; `kampalo_find_tools` shows its arguments.

For reports on existing campaigns use `campaign-performance-brief`. For a simple pause or budget change use `automate-kampalo-work`. Kampalo cannot create Google Ads or TikTok campaigns.

## Before building

Agree on the goal, ad account, countries and audience, daily or total budget, dates, landing page and creative. Ask for what is missing in one message. Never choose a budget for the user.

| Look up | Tools |
| --- | --- |
| Ad account and currency | `meta_list_ad_accounts` |
| Facebook Page | `meta_list_connections`, then `meta_list_pages` |
| Pixel, and whether it receives events | `meta_list_pixels`, `meta_get_pixel_stats` |
| What worked before | `creatives_get_analysis`, `meta_get_top_spend_campaigns` |
| Existing structure and ads | `meta_list_campaigns`, `meta_list_campaign_adsets`, `meta_list_adset_ads`, `meta_get_campaign_creatives` |

## Build in order

1. **Show the whole plan** in one table: campaign, ad sets, ads, budget, dates, and status PAUSED.
2. `meta_create_campaign`: `objective` is a Meta value such as `OUTCOME_TRAFFIC`, `OUTCOME_LEADS` or `OUTCOME_SALES`.
3. `meta_create_adset` with the new `campaign_id`. `targeting` is a Meta targeting object, for example `{"geo_locations": {"countries": ["GB"]}}`. Set `optimization_goal` to match the objective; it defaults to `LINK_CLICKS`. Optimizing for a pixel event or a Page also needs `promoted_object`, sent in `extra`.
4. `meta_create_ad` with the new `adset_id` and either a `creative_id` or a `creative` object. Kampalo cannot upload images or videos, so the media must already be in the Meta ad account.
5. Read the result back with `meta_get_campaign`, `meta_list_campaign_adsets` and `meta_list_adset_ads`.

Each call returns a preview until `confirm=true`. One yes to the full plan covers creating those paused items. If anything in the plan changes, ask again.

## Rules

1. **Budgets are whole numbers in the currency's smallest unit:** 50.00 USD is `5000`. Yen and other currencies without decimals are not multiplied. Always show the user the normal amount.
2. Put the budget on the campaign or on its ad sets, not both. If the campaign uses ad set budgets, change it with `meta_update_adset`.
3. **Keep everything PAUSED.** Going live is a separate question: state the budget, then use `meta_activate_campaign`. Ad sets and ads created paused also need `status=ACTIVE` through `meta_update_adset` and `meta_update_ad`.
4. Housing, employment, credit, financial services and political ads must be declared in `special_ad_categories`. Ask if the product might qualify. Never skip this to get wider targeting.
5. `bid_strategy` is not applied when a campaign is created. Set it afterwards with `meta_update_campaign`.
6. If a step fails, stop. Give Meta's error and list what already exists, so a retry does not create duplicates.
7. The delete tools cannot be undone. Prefer pausing, and delete only what the user named.
8. Never invent claims, prices, reviews or offers in ad text.

## Answer

List each item with its name, id and status. Say plainly that nothing is spending, or what is now live and its budget.
