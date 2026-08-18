-- ============================================================
-- day to day survey, one table
-- Paste this whole file into the Supabase SQL editor and run it.
-- ============================================================

create table if not exists responses (
  id              uuid primary key default gen_random_uuid(),
  name            text not null check (char_length(name) between 1 and 80),
  time_cost       text[] not null check (array_length(time_cost, 1) between 1 and 10),
  time_cost_more  text check (char_length(time_cost_more) <= 1000),
  at_hand         text[] not null check (array_length(at_hand, 1) between 1 and 20),
  at_hand_other   text check (char_length(at_hand_other) <= 200),
  starts_at       text not null check (char_length(starts_at) <= 120),
  one_thing       text not null check (char_length(one_thing) between 1 and 300),
  own_tracking    text not null check (char_length(own_tracking) between 1 and 300),
  easier          text check (char_length(easier) <= 2000),
  created_at      timestamptz not null default now()
);

alter table responses enable row level security;

-- anyone with the link can submit
drop policy if exists responses_public_insert on responses;
create policy responses_public_insert on responses
  for insert to anon with check (true);

-- nobody can read them back without signing in
drop policy if exists responses_read on responses;
create policy responses_read on responses
  for select to authenticated using (true);

-- signed in, you can also throw out junk
drop policy if exists responses_delete on responses;
create policy responses_delete on responses
  for delete to authenticated using (true);
