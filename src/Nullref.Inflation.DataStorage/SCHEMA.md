# Schema

Every table has `id uuid` (primary key) and `created_by`, `created_timestamp`, `modified_by`, `modified_timestamp`. Every foreign key is `ON DELETE RESTRICT`. `?` marks a nullable column.

| Table | Columns | Indexes |
|---|---|---|
| `contributor` | secret_hash, is_blocked | |
| `store` | name, chain?, latitude, longitude, country_code, state?, region?, city, address?, postal_code?, source, source_id?, scan_count (filled daily by the API) | (latitude, longitude); unique (source, source_id) where source_id is not null |
| `store_source_match` | store_id, source, source_id | unique (source, source_id); store_id |
| `product` | gtin, brand?, name_raw, name_en?, quantity, unit, grade? | unique gtin; (modified_timestamp, id) |
| `capture` | contributor_id, client_capture_id, store_id, observed_at, utc_offset_minutes, status, photo_path?, scanned_barcode?, product_barcode?, price?, currency_code?, price_type?, name_raw?, brand?, quantity?, unit?, unit_price_label?, extraction? (jsonb), review_reasons (text[]), processed_at?, attempts, scan_session_id?, detected_barcodes? (jsonb), barcodes_differed | unique (contributor_id, client_capture_id); (contributor_id, observed_at); store_id; scan_session_id; (status, created_timestamp); created_timestamp including status, contributor_id |
| `tag_barcode_evidence` | scope_key, chain?, country_code, matches, mismatches, contributor_ids (uuid[]), contributors, last_evidence_at, trusted_at? | unique scope_key |
| `shelf_code` | code, scope_key, product_id, country_code, chain?, store_id?, confirmation_count | unique (scope_key, code); (modified_timestamp, id); product_id; store_id |
| `code_bridge` | scope_key, code, gtin?, source, evidence?, fetched_at | unique (scope_key, code); (modified_timestamp, id) |
| `price_observation` | capture_id, product_id, store_id, contributor_id, observed_at, price, currency_code, price_type, quantity, unit, unit_price_label? | unique capture_id; product_id; store_id; contributor_id; observed_at including store_id, contributor_id, currency_code, price_type |
| `ai_call` | started_at, duration_ms, operation, outcome, provider, model, upstream_provider?, response_id?, http_status?, finish_reason?, error_type?, input_tokens?, output_tokens?, reasoning_tokens?, cache_read_tokens?, cache_write_tokens?, cost_usd? (numeric(18,10)), raw_usage?, max_tokens, image_bytes, image_width?, image_height?, contributor_id?, capture_id?, client_request_id? (no foreign keys) | started_at; capture_id |
| `scan_session` | contributor_id, store_id, started_at, ended_at | (contributor_id, started_at); store_id; started_at including store_id, contributor_id, ended_at |

Decimals and coordinates are `numeric(18,4)`; dates are `timestamp with time zone`; enums are `integer`; strings are `character varying` with `ci_collation`.

## system_setting

Key and value pairs changed without a release; `key` is unique. Used by the app compatibility check (`../../docs/api-compatibility.md`).
