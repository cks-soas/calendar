-- CKS Events Calendar: term dates and booked events, January–April 2027.
-- Run once in Supabase > SQL Editor. Safe to run again: nothing is added twice.

-- 1) Term and break periods (shown on the calendar; edit later in Table Editor > periods)
create table if not exists public.periods (
  id          serial primary key,
  label       text not null,
  kind        text not null check (kind in ('term','break')),
  start_date  date not null,
  end_date    date not null,
  check (end_date >= start_date)
);
alter table public.periods enable row level security;
grant select on public.periods to anon, authenticated;
drop policy if exists "anyone can read periods" on public.periods;
create policy "anyone can read periods" on public.periods for select to anon, authenticated using (true);

insert into public.periods (label, kind, start_date, end_date)
select v.label, v.kind, v.s::date, v.e::date
from (values
  ('Term',         'term',  '2027-01-18', '2027-04-23'),
  ('Easter break', 'break', '2027-03-22', '2027-04-11')
) as v(label, kind, s, e)
where not exists (
  select 1 from public.periods p where p.label = v.label and p.start_date = v.s::date
);

-- 2) Events already booked (details to be filled in on the calendar with Edit)
insert into public.events (title, date, start_time, venue, poc)
select 'CKS event (details TBC)', d::date, '', 'TBC', 'TBC'
from (values ('2027-02-05'), ('2027-02-19'), ('2027-03-05'), ('2027-03-19')) as v(d)
where not exists (
  select 1 from public.events e where e.date = v.d::date and e.title = 'CKS event (details TBC)'
);

select 'periods' as what, count(*) from public.periods
union all
select 'events', count(*) from public.events;
