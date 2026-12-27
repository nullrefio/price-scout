-- READ ONLY. Lists stored codes that fail the product code rule (see Gtin.IsProductCode).
-- Changes nothing. Run it by hand, for example:
--   psql -h localhost -U <user> -d <database> -f docs/sql/find-non-product-codes.sql
-- product.gtin is already the 14-digit form with a checked digit, so only the ranges are tested.
-- A GTIN-14 that starts with six zeros is an EAN-8 or a shop's own number. They cannot be told
-- apart once padded, except that an EAN-8 never starts with 0 or 2.

SELECT 'product' AS source, p.id::text AS id, p.gtin::text AS code, p.name::text AS note
FROM product p
WHERE (p.gtin LIKE '000000%' AND substr(p.gtin, 7, 1) IN ('0', '2'))
   OR (p.gtin NOT LIKE '000000%' AND substr(p.gtin, 2) ~ '^(02|04|05|2|98|99)')

UNION ALL

-- Captures whose package barcode, as scanned, is not a product code by its range.
SELECT 'capture.product_barcode', c.id::text, c.product_barcode::text, c.status::text
FROM capture c
WHERE c.product_barcode IS NOT NULL
  AND lpad(regexp_replace(c.product_barcode, '\D', '', 'g'), 14, '0') ~ '^(000000[02]|.(02|04|05|2|98|99))'
ORDER BY 1, 3;
