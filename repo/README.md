# Databricks AI Functions — SQL Examples

All the SQL from the Data Depth video **"Databricks AI Functions: Call LLMs From SQL"**.

Covers: `ai_classify`, `ai_analyze_sentiment`, `ai_summarize`, `ai_extract`, `ai_mask`, `ai_query`,
a production ticket-triage pattern, and a system-billing-tables query to track your AI spend.

## How AI Functions are billed (the short version)

Two separate meters:
1. **Your SQL warehouse / cluster** — DBUs per hour, as always.
2. **The foundation model endpoint** — DBUs **per million tokens** (pay-per-token).

Small models run ~2 DBU per 1M input tokens (~$0.15 at ~$0.07/DBU). Classifying 100K average
support tickets ≈ $3. Filter rows *before* the AI function — excluded rows are tokens you don't pay for.

## Run it

Open `ai_functions_examples.sql` in a Databricks SQL warehouse. Some functions are in Public
Preview — check availability in your cloud/region:
https://docs.databricks.com/aws/en/large-language-models/ai-functions
