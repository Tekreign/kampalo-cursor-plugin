# Performance tools

Server id: `kampalo`. The server has over 500 tools; these are the ones to start with. Each tool's own schema is the authority on its arguments.

The tools marked * share these arguments: `client_id`, `days`, `date_from`, `date_to`, `range_preset`, `limit`. Others take the dates in their own schema, often `date_from`, `date_to` and `range`.

## Overview

| Tool | Purpose |
| --- | --- |
| `overview_get_account` * | What is connected |
| `meta_insights_compare_platforms` * | Google vs Meta |
| `workspace_get_overall_stats`, `workspace_get_overall_trends` | Google + Meta totals and daily trends |
| `brands_list` | Brands the user can open, for `client_id` |
| `boards_list`, `boards_get_overview` | One dashboard per website, across channels |
| `workspace_check_integrations`, `workspace_list_sync_jobs` | Connection health and sync status |

## Paid

| Tool | Purpose | Extra args |
| --- | --- | --- |
| `google_ads_get_summary` * | Totals | `activity_only` |
| `google_ads_get_campaigns` * | Per campaign | `campaign_name`, `sort_by` (`spend`, `roas`, `conversions`, `name`), `activity_only` |
| `google_ads_get_trends` * | Trends over time | |
| `google_ads_get_search_terms` | Search terms that triggered ads | see schema |
| `meta_ads_get_summary` * | Totals | `activity_only` |
| `meta_ads_get_campaigns` * | Per campaign | `campaign_name`, `sort_by`, `activity_only` |
| `meta_get_campaign_breakdown_age_gender`, `_device`, `_hourly`, `_placement`, `_region` | One campaign split by audience | see schema |
| `google_ads_get_fatigue`, `meta_ads_get_fatigue` * | Ads losing effect | |
| `meta_insights_get_anomalies` * | Unusual changes | |
| `tiktok_list_connections`, `tiktok_get_analytics`, `tiktok_get_best_ad` | TikTok Ads | see schema |
| `sa360_get_overall_stats`, `sa360_list_campaigns` | Search Ads 360 | see schema |
| `creatives_get_analysis` | Creative scores and winning patterns | `days`, `platform` (`all`, `meta`, `tiktok`), `limit` |
| `budgets_list`, `budgets_get_pacing` | Monthly budgets, pacing and forecast | |

## Analytics

| Tool | Purpose | Extra args |
| --- | --- | --- |
| `analytics_get_ga4_metrics` * | Traffic and conversions | `property_name` |
| `analytics_get_ai_referrals` * | Visits from ChatGPT, Perplexity, Gemini | `property_name` |
| `analytics_get_organic_roi` * | Search landing pages joined with GA4 | `property_name` |
| `analytics_get_checkout_funnel` * | Add to cart, checkout, purchase | `property_name` |
| `analytics_run_report` | Custom GA4 report | `property_id`, `metrics`, `dimensions`, `start_date`, `end_date` |
| `clarity_get_insights` | Microsoft Clarity behaviour data | see schema |

## Commerce

| Tool | Purpose | Extra args |
| --- | --- | --- |
| `shopify_get_overview` * | Revenue, orders, AOV, channel mix, top products, blended MER | `campaign_name` |
| `shopify_list_orders`, `shopify_list_products`, `shopify_list_customers` | Store records | see schema |
| `profit_get_contribution` | Revenue minus ad spend, product cost and overhead | `date_from`, `date_to`, `range` |
| `profit_get_ltv` | Lifetime value and LTV:CAC | `window` (days) |

## Facebook Page and Instagram

Call `meta_organic_get_overview` first when `page_id` or `ig_user_id` is unknown.

| Tool | Purpose | Extra args |
| --- | --- | --- |
| `meta_organic_get_overview` * | Pages and linked Instagram accounts | |
| `meta_organic_get_page_insights`, `meta_organic_get_page_posts` * | Page results and posts | `page_id` |
| `meta_organic_get_ig_insights`, `meta_organic_get_ig_media` * | Instagram results and posts | `ig_user_id` |
