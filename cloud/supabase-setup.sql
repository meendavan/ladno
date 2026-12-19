-- LADNO cloud sync: run once in Supabase → SQL Editor → New query → Run.
-- One table holds every record (ingredients, recipes, sales, orders, customers, settings).
-- Row-level security: a signed-in user can only ever read or write her own rows.

create table if not exists public.ladno_records (
  owner      uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  kind       text        not null,
  id         text        not null,
  data       jsonb,
  deleted    boolean     not null default false,
  edited_at  timestamptz not null default now(),  -- when the change was made on the device
  updated_at timestamptz not null default now(),  -- when the server received it (used to fetch changes)
  primary key (owner, kind, id)
);
create index if not exists ladno_records_owner_updated on public.ladno_records (owner, updated_at);

alter table public.ladno_records enable row level security;

drop policy if exists "own rows: read"   on public.ladno_records;
drop policy if exists "own rows: insert" on public.ladno_records;
drop policy if exists "own rows: update" on public.ladno_records;
create policy "own rows: read"   on public.ladno_records for select to authenticated using ((select auth.uid()) = owner);
create policy "own rows: insert" on public.ladno_records for insert to authenticated with check ((select auth.uid()) = owner);
create policy "own rows: update" on public.ladno_records for update to authenticated using ((select auth.uid()) = owner) with check ((select auth.uid()) = owner);
-- No delete policy: deletions are kept as "deleted" markers so every device learns about them.

grant select, insert, update on public.ladno_records to authenticated;
revoke all on public.ladno_records from anon;

-- Server stamps the receive time, and an older edit never overwrites a newer one
-- (a device that was offline for a while can't undo what the other device did later).
create or replace function public.ladno_records_stamp() returns trigger
language plpgsql set search_path = '' as $$
begin
  if tg_op = 'UPDATE' and new.edited_at < old.edited_at then
    return old;
  end if;
  new.updated_at := clock_timestamp();
  return new;
end $$;

drop trigger if exists ladno_records_stamp on public.ladno_records;
create trigger ladno_records_stamp before insert or update on public.ladno_records
  for each row execute function public.ladno_records_stamp();
