-- Newer Supabase projects no longer auto-grant table privileges on the public
-- schema to the API roles. Row-level security (enabled on every table) still
-- decides which rows each user can touch; these grants only let the roles reach
-- the tables at all. anon gets nothing.
grant usage on schema public to authenticated, service_role;
grant select, insert, update, delete on all tables in schema public to authenticated;
grant all on all tables in schema public to service_role;
grant usage, select on all sequences in schema public to authenticated, service_role;

alter default privileges in schema public
  grant select, insert, update, delete on tables to authenticated;
alter default privileges in schema public
  grant all on tables to service_role;
alter default privileges in schema public
  grant usage, select on sequences to authenticated, service_role;
