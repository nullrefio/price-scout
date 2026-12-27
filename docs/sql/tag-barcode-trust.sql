-- READ ONLY. What verified captures say about each chain's shelf tags, and which chains are trusted by that.
-- Chains listed in TagBarcodes:VerifiedChains are trusted by configuration and need no row here.
--   psql -h localhost -U <user> -d <database> -f docs/sql/tag-barcode-trust.sql
SELECT scope_key, chain, country_code, matches, mismatches, contributors,
       round(mismatches::numeric / nullif(matches + mismatches, 0), 2) AS mismatch_rate,
       CASE WHEN trusted_at IS NULL THEN 'not trusted' ELSE 'trusted' END AS state,
       trusted_at, last_evidence_at
FROM tag_barcode_evidence
ORDER BY country_code, scope_key;
