-- Run only after the app with this level is on the download page. See docs/api-compatibility.md.
-- psql ... -v level=2 -f set-min-app-level.sql
INSERT INTO system_setting (id, key, value, created_by, created_timestamp, modified_by, modified_timestamp)
VALUES (gen_random_uuid(), 'MinAppApiLevel', :'level', 'manual', now(), 'manual', now())
ON CONFLICT (key) DO UPDATE SET value = excluded.value, modified_by = 'manual', modified_timestamp = now();
