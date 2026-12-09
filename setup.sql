-- CKS Events Calendar: run this once in Supabase > SQL Editor.
-- Anyone with the link can VIEW events; only signed-in staff can add, edit or delete.

create table if not exists public.events (
  id          uuid primary key default gen_random_uuid(),
  title       text not null check (char_length(title) <= 140),
  date        date not null,
  start_time  text not null,
  end_time    text,
  venue       text not null check (char_length(venue) <= 140),
  poc         text not null check (char_length(poc) <= 100),
  poc_email   text,
  partner     text,
  summary     text check (char_length(summary) <= 1200),
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

alter table public.events enable row level security;

grant select on public.events to anon, authenticated;
grant insert, update, delete on public.events to authenticated;

drop policy if exists "anyone can read events" on public.events;
drop policy if exists "staff can add events" on public.events;
drop policy if exists "staff can edit events" on public.events;
drop policy if exists "staff can delete events" on public.events;

-- To make the calendar staff-only (no public viewing), change "to anon, authenticated" below to "to authenticated".
create policy "anyone can read events"  on public.events for select to anon, authenticated using (true);
create policy "staff can add events"    on public.events for insert to authenticated with check (true);
create policy "staff can edit events"   on public.events for update to authenticated using (true) with check (true);
create policy "staff can delete events" on public.events for delete to authenticated using (true);
