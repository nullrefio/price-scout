\pset pager off
\timing off
set client_min_messages = warning;
set timezone = 'UTC';

create temp table q(n serial, label text, sql text);
create temp table r(phase text, label text, ms numeric, buffers bigint, plan text);

create function pg_temp.bench(phase text) returns void language plpgsql as $f$
declare
  item record; j json; best numeric; t numeric; buf bigint; nodes text;
begin
  for item in select * from q order by n loop
    best := null;
    for i in 1..3 loop
      execute 'explain (analyze, buffers, format json) ' || item.sql into j;
      t := (j->0->>'Execution Time')::numeric;
      if best is null or t < best then best := t; end if;
    end loop;
    buf := (j->0->'Plan'->>'Shared Hit Blocks')::bigint + (j->0->'Plan'->>'Shared Read Blocks')::bigint;
    with recursive p(node) as (
      select j->0->'Plan'
      union all
      select c from p, json_array_elements(p.node->'Plans') c
    )
    select string_agg(distinct (node->>'Node Type') || coalesce(' ' || (node->>'Index Name'), ' ' || (node->>'Relation Name'), ''), '; ')
      into nodes from p where node->>'Relation Name' is not null or node->>'Index Name' is not null;
    insert into r values (phase, item.label, round(best, 2), buf, nodes);
  end loop;
end $f$;

select product_id as prod from price_observation group by 1 order by count(*) desc limit 1 \gset
select contributor_id as who from capture group by 1 order by count(*) desc limit 1 \gset
select store_id as shop from price_observation group by 1 order by count(*) desc limit 1 \gset

-- Mobile and phone API
insert into q(label, sql) values
('api: product trend (all countries)', format($$select p.contributor_id,p.store_id,p.observed_at,p.price,p.currency_code,p.quantity,p.unit,s.country_code from price_observation p join store s on s.id=p.store_id where p.product_id=%L and p.price_type=1$$, :'prod')),
('api: usual-price check', format($$select p.price,p.quantity,p.unit from price_observation p join store s on s.id=p.store_id where p.product_id=%L and p.price_type=1 and p.currency_code='USD' and s.country_code='US' and p.observed_at>='2026-06-19'$$, :'prod')),
('api: profile distinct products', format($$select count(*) from (select distinct product_id from price_observation where contributor_id=%L) x$$, :'who')),
('api: profile status counts', format($$select status,count(*) from capture where contributor_id=%L group by 1$$, :'who')),
('api: profile distinct stores', format($$select count(*) from (select distinct store_id from capture where contributor_id=%L) x$$, :'who')),
('api: profile scan times', format($$select observed_at,utc_offset_minutes from capture where contributor_id=%L$$, :'who')),
('api: inflation tab, my products', format($$select distinct p.product_id,s.country_code,p.currency_code from price_observation p join store s on s.id=p.store_id where p.contributor_id=%L$$, :'who')),
('api: inflation tab, their prices', format($$select p.product_id,pr.name_raw,p.contributor_id,p.store_id,p.observed_at,p.price,p.currency_code,p.quantity,p.unit,s.country_code from price_observation p join product pr on pr.id=p.product_id join store s on s.id=p.store_id where p.product_id in (select distinct product_id from price_observation where contributor_id=%L) and p.price_type=1$$, :'who')),
('api: history page 1', format($$select id from capture where contributor_id=%L order by observed_at desc, id limit 20$$, :'who')),
('api: history, status filter (to verify)', format($$select id from capture where contributor_id=%L and status=3 order by observed_at desc, id limit 20$$, :'who')),
('api: history count', format($$select count(*) from capture where contributor_id=%L$$, :'who')),
('api: scan sessions page 1', format($$select id from scan_session where contributor_id=%L order by started_at desc limit 20$$, :'who')),
('api: scan session assignment', format($$select id from capture where contributor_id=%L and observed_at<=now() order by observed_at desc limit 1$$, :'who')),
('api: processor poll', $$select id from capture where status=1 and (attempts=0 or modified_timestamp<now()) order by created_timestamp limit 20$$),
('api: nearby 1 km, New York', $$select * from store where latitude between 40.7038 and 40.7218 and longitude between -74.0179 and -73.9941 order by (latitude-40.7128)^2+0.5746*(longitude+74.0060)^2 limit 100$$),
('api: nearby 10 km, New York', $$select * from store where latitude between 40.6229 and 40.8027 and longitude between -74.1246 and -73.8874 order by (latitude-40.7128)^2+0.5746*(longitude+74.0060)^2 limit 100$$),
('api: nearby 50 km, New York', $$select * from store where latitude between 40.2632 and 41.1624 and longitude between -74.5991 and -73.4129 order by (latitude-40.7128)^2+0.5746*(longitude+74.0060)^2 limit 100$$),
('api: nearby 50 km, name search', $$select * from store where latitude between 40.2632 and 41.1624 and longitude between -74.5991 and -73.4129 and name collate "und-x-icu" ilike '%market%' order by (latitude-40.7128)^2+0.5746*(longitude+74.0060)^2 limit 100$$),
('api: product list page 1', $$select * from product order by name_raw, id limit 20$$),
('trends: markets', $$select s.country_code,p.currency_code,count(*),max(p.observed_at) from price_observation p join store s on s.id=p.store_id group by 1,2$$),
('trends: monthly, 24 months', $$select p.product_id,p.unit,extract(year from p.observed_at),extract(month from p.observed_at),p.price_type,count(*),count(distinct p.store_id),sum(ln(p.price::float8)),sum(ln(p.quantity::float8)) from price_observation p join store s on s.id=p.store_id where p.currency_code='USD' and s.country_code='US' and p.observed_at>='2024-12-01' and p.price>0 and p.quantity>0 group by 1,2,3,4,5$$),
('trends: chain rows, 6 months', $$select s.chain,p.product_id,p.unit,count(*),sum(ln(p.price::float8)-ln(p.quantity::float8)) from price_observation p join store s on s.id=p.store_id where p.currency_code='USD' and s.country_code='US' and p.observed_at>='2026-06-01' and p.price>0 and p.quantity>0 and s.chain is not null and p.price_type=1 group by 1,2,3$$);

-- Admin API (30 days: 2026-11-17 to 2026-12-17)
insert into q(label, sql) values
('admin: summary, stores total', $$select count(*) from store$$),
('admin: summary, stores last 30 days', $$select count(*) from store where created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17'$$),
('admin: summary, user stores total', $$select count(*) from store where source=1$$),
('admin: activity, user stores by day', $$select date_trunc('day',created_timestamp),count(*) from store where source=1 and created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17' group by 1$$),
('admin: summary, observations total', $$select count(*) from price_observation$$),
('admin: summary, awaiting review', $$select count(*) from capture where status in (3,5)$$),
('admin: summary, active contributors 30d', $$select count(distinct contributor_id) from capture where created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17'$$),
('admin: activity, captures by day/status', $$select date_trunc('day',created_timestamp),status,count(*) from capture where created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17' group by 1,2$$),
('admin: breakdown, by country 30d', $$select s.country_code,count(*),count(distinct p.store_id),count(distinct p.contributor_id) from price_observation p join store s on s.id=p.store_id where p.observed_at>='2026-11-17' and p.observed_at<'2026-12-17' group by 1$$),
('admin: breakdown, top stores 30d', $$select store_id,count(*),count(distinct contributor_id) from price_observation where observed_at>='2026-11-17' and observed_at<'2026-12-17' group by 1 order by 2 desc,1 limit 10$$),
('admin: breakdown, top contributors 30d', $$select contributor_id,count(*),count(*) filter (where status=2),max(created_timestamp) from capture where created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17' group by 1 order by 2 desc,1 limit 10$$),
('admin: pipeline, one reading count 30d', $$select count(*) from capture where created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17' and extraction is null and photo_path is not null$$),
('admin: pipeline, barcode count 30d', $$select count(*) from capture where created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17' and scanned_barcode is not null$$),
('admin: pipeline, all-time by status', $$select status,count(*) from capture group by 1$$),
('admin: catalog, captures with photo', $$select count(*) from capture where photo_path is not null$$),
('admin: catalog, products without price', $$select count(*) from product pr where not exists (select 1 from price_observation p where p.product_id=pr.id)$$),
('admin: catalog, stores without price', $$select count(*) from store s where not exists (select 1 from price_observation p where p.store_id=s.id)$$),
('admin: catalog, stores by country', $$select country_code,count(*) from store group by 1$$),
('admin: catalog, stores without chain', $$select count(*) from store where chain is null$$),
('admin: catalog, stores without region', $$select count(*) from store where region is null$$),
('admin: catalog, stores without coordinates', $$select count(*) from store where latitude=0 and longitude=0$$),
('admin: top products', $$select pr.id,pr.gtin,(select count(*) from price_observation p where p.product_id=pr.id) n from product pr order by n desc,pr.name_raw,pr.id limit 20$$),
('admin: sessions, scans per session 30d', $$select n,count(*) from (select c.scan_session_id,count(*) n from capture c join scan_session s on s.id=c.scan_session_id where s.started_at>='2026-11-17' and s.started_at<'2026-12-17' group by 1) x group by 1$$),
('admin: sessions, captures without session 30d', $$select count(*) from capture where scan_session_id is null and created_timestamp>='2026-11-17' and created_timestamp<'2026-12-17'$$);

select pg_temp.bench('warmup');
delete from r;
select pg_temp.bench('before');

begin;
set local lock_timeout = '5s';
create index t_po_product on price_observation (product_id, price_type, observed_at) include (store_id, contributor_id, price, currency_code, quantity, unit);
create index t_po_contributor on price_observation (contributor_id, product_id) include (store_id, currency_code);
create index t_cap_contributor on capture (contributor_id, observed_at) include (status, store_id, utc_offset_minutes, scan_session_id);
create index t_cap_status on capture (contributor_id, status, observed_at);
create index t_store_created on store (created_timestamp) include (source);
create index t_store_user on store (created_timestamp) where source = 1;
create index t_store_country on store (country_code);
create index t_po_trends on price_observation (currency_code, observed_at) include (store_id, product_id, price_type, price, quantity, unit);
create index t_cap_photo on capture (created_timestamp) where photo_path is not null;
select pg_temp.bench('after');
select relname, pg_size_pretty(pg_relation_size(oid)) from pg_class where relname like 't\_%' and relkind='i' order by 1;

\echo === RESULTS
select b.label, b.ms as before_ms, a.ms as after_ms, b.buffers as before_buf, a.buffers as after_buf from r b join r a on a.label=b.label and a.phase='after' join q on q.label=b.label where b.phase='before' order by q.n;
\echo === PLANS
select phase, label, plan from r order by label, phase desc;
rollback;
