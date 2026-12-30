-- The five secondary indexes on requestors cost more than they gave. The upsert
-- sets every indexed column, so each sighting rewrote all five entries: six
-- billed rows for one visitor, about 300,000 a day. Nothing looks a requestor up
-- by them: the dashboard's queries group or average the whole table, which reads
-- every row with or without an index. The primary key (client_ip) stays.
DROP INDEX IF EXISTS idx_requestors_last_seen;
DROP INDEX IF EXISTS idx_requestors_band;
DROP INDEX IF EXISTS idx_requestors_asn;
DROP INDEX IF EXISTS idx_requestors_zone;
DROP INDEX IF EXISTS idx_requestors_fallback;
