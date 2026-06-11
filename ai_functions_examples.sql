-- Databricks AI Functions — all examples from the Data Depth video
-- "Databricks AI Functions: Call LLMs From SQL"
-- Run these on a Databricks SQL warehouse (some functions are in Public Preview;
-- check availability in your cloud/region).

-- ---------------------------------------------------------------
-- 1. ai_classify — label support tickets
-- ---------------------------------------------------------------
SELECT
  ticket_id,
  description,
  ai_classify(
    description,
    ARRAY('billing', 'login_issue', 'bug_report',
          'feature_request', 'urgent_outage')
  ) AS category
FROM support_tickets;

-- ---------------------------------------------------------------
-- 2. ai_analyze_sentiment + ai_summarize — review digest
-- ---------------------------------------------------------------
SELECT
  review_id,
  ai_analyze_sentiment(review_text) AS sentiment,
  ai_summarize(review_text, 20)     AS short_summary
FROM product_reviews
WHERE review_date >= current_date() - 7;

-- ---------------------------------------------------------------
-- 3. ai_extract — unstructured email -> structured fields
-- ---------------------------------------------------------------
SELECT
  email_id,
  ai_extract(
    email_body,
    ARRAY('customer_name', 'order_number',
          'requested_action', 'deadline')
  ) AS fields
FROM inbound_emails;

-- ---------------------------------------------------------------
-- 4. ai_mask — PII redaction
-- ---------------------------------------------------------------
SELECT
  ai_mask(
    chat_transcript,
    ARRAY('person', 'email', 'phone')
  ) AS safe_transcript
FROM support_chats;

-- ---------------------------------------------------------------
-- 5. ai_query — custom prompt, custom model
-- ---------------------------------------------------------------
SELECT
  ai_query(
    'databricks-meta-llama-3-3-70b-instruct',
    CONCAT('You are a risk analyst. In one sentence, flag any ',
           'compliance risk in this contract clause: ', clause_text)
  ) AS risk_assessment
FROM contract_clauses;

-- ---------------------------------------------------------------
-- 6. Production pattern — scheduled ticket triage (idempotent)
-- ---------------------------------------------------------------
CREATE OR REPLACE TABLE triaged_tickets AS
SELECT
  ticket_id,
  ai_classify(body, ARRAY('urgent', 'high', 'medium', 'low')) AS priority,
  ai_extract(body, ARRAY('affected_system', 'customer_tier'))  AS entities,
  ai_summarize(body, 30)                                       AS tldr
FROM raw_tickets
WHERE processed_at IS NULL;  -- only new rows: don't pay to reclassify

-- ---------------------------------------------------------------
-- 7. Where did my AI spend go? (system billing tables)
-- ---------------------------------------------------------------
SELECT
  usage_date,
  sku_name,
  SUM(usage_quantity) AS dbus
FROM system.billing.usage
WHERE billing_origin_product IN ('MODEL_SERVING', 'AI_FUNCTIONS')
GROUP BY usage_date, sku_name
ORDER BY usage_date DESC;
