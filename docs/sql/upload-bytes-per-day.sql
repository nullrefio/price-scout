-- Bytes of photos received per day and way of taking them, from what the captures hold.
-- A shelf photo is counted once. A photo that made no capture (a shelf with no readable tag) and a
-- discarded capture are not here; the API log has every "Photo received" line.
select date_trunc('day', created_timestamp)::date as day,
       coalesce(upload_mode, 'unknown') as mode,
       count(*) as photos,
       sum(uploaded_bytes) as uploaded_bytes,
       round(avg(uploaded_bytes)) as average_bytes,
       sum(stored_bytes) as stored_bytes
from capture
where uploaded_bytes is not null
group by 1, 2
order by 1 desc, 2;
