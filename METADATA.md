# Video #2 — Databricks AI Functions: Upload Metadata

## Title

```
Databricks AI Functions: Call LLMs From SQL (ai_classify, ai_extract) — And What It Really Costs
```

(Alternative shorter: `LLMs Inside Your SQL: Databricks AI Functions Explained (With Real Pricing)`)

## Description

```
Databricks lets you call a large language model from inside a SQL SELECT statement — no Python, no API keys, no endpoints. In this video I walk through the full AI Functions family (ai_classify, ai_extract, ai_summarize, ai_analyze_sentiment, ai_mask, ai_parse_document, ai_query and more) with real SQL examples, explain the part everyone gets wrong — pricing: these bill PER TOKEN on a separate meter from your cluster/warehouse DBUs — and show the production patterns teams are actually running today, like automated support-ticket triage.

⏱️ Chapters
00:00 LLMs from a SELECT statement
01:00 What an AI Function actually is
02:00 The full function family (2026)
03:00 ai_classify — labels at scale
04:00 ai_analyze_sentiment + ai_summarize
04:50 ai_extract — unstructured → structured
05:40 ai_mask — PII redaction in one line
06:30 ai_query — bring your own prompt & model
07:20 How pricing REALLY works (two meters)
08:20 The actual per-token numbers
09:10 Worked example: 100K tickets ≈ $3
10:00 Why it's this cheap
10:50 Production use: ticket triage pipeline
12:00 Gotchas nobody mentions
13:00 The interview angle
14:00 Recap

#databricks #ai #sql #dataengineering #llm #aifunctions #lakehouse
```

## Tags

```
databricks, databricks ai functions, ai_classify, ai_query, ai_extract, databricks sql, llm sql, databricks tutorial, data engineering, databricks pricing, foundation model api, batch inference, databricks 2026, lakehouse ai, ai in sql
```

## Upload checklist (same flow as video #1)

1. studio.youtube.com → Create → Upload videos → `render/final.mp4`
2. Paste title + description + tags above
3. Thumbnail: `thumbnail.png` (this folder)
4. Audience: **not made for kids** · Show more → **Altered content: Yes**
5. Visibility: Public → Publish
6. After publish: add to "End-to-End Projects"/tutorials playlist; consider a pinned comment with the docs link https://docs.databricks.com/aws/en/large-language-models/ai-functions

## Research sources used (for your reference, not the description)

- Function list: https://docs.databricks.com/aws/en/large-language-models/ai-functions
- Pricing (DBU per 1M tokens): https://www.databricks.com/product/pricing/foundation-model-serving
- ai_classify / ai_summarize / ai_query docs: https://docs.databricks.com/aws/en/sql/language-manual/functions/ai_classify
- Production ticket-triage case study: https://medium.com/@AI-on-Databricks/transforming-customer-support-automated-ticket-classification-with-databricks-ai-functions-014d8b53f1ed
