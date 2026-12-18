-- A Place Between: community words and comments with admin moderation.
-- Run this once in Supabase SQL Editor.
-- Replace YOUR_ADMIN_EMAIL with the same admin email used in story-submissions.sql.
-- If the community_words table already exists, this safely adds the optional location field.

create table if not exists public.community_words (
  id uuid primary key default gen_random_uuid(),
  body text not null check (char_length(body) between 1 and 1200),
  pen_name text not null default 'Anonymous' check (char_length(pen_name) <= 50),
  location text check (char_length(location) <= 100),
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz not null default now()
);

alter table public.community_words add column if not exists location text;

create table if not exists public.word_comments (
  id uuid primary key default gen_random_uuid(),
  word_id uuid not null references public.community_words(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 600),
  pen_name text not null default 'Anonymous' check (char_length(pen_name) <= 50),
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz not null default now()
);

alter table public.community_words enable row level security;
alter table public.word_comments enable row level security;

drop policy if exists "Anyone can submit community words" on public.community_words;
create policy "Anyone can submit community words" on public.community_words
for insert to anon, authenticated with check (status = 'pending');

drop policy if exists "Public can read approved community words" on public.community_words;
create policy "Public can read approved community words" on public.community_words
for select to anon, authenticated using (status = 'approved');

drop policy if exists "Owner can read all community words" on public.community_words;
create policy "Owner can read all community words" on public.community_words
for select to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Owner can update community words" on public.community_words;
create policy "Owner can update community words" on public.community_words
for update to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL')
with check ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Owner can delete community words" on public.community_words;
create policy "Owner can delete community words" on public.community_words
for delete to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Anyone can submit word comments" on public.word_comments;
create policy "Anyone can submit word comments" on public.word_comments
for insert to anon, authenticated with check (
  status = 'pending' and exists (
    select 1 from public.community_words w
    where w.id = word_id and w.status = 'approved'
  )
);

drop policy if exists "Public can read approved comments on approved words" on public.word_comments;
create policy "Public can read approved comments on approved words" on public.word_comments
for select to anon, authenticated using (
  status = 'approved' and exists (
    select 1 from public.community_words w
    where w.id = word_id and w.status = 'approved'
  )
);

drop policy if exists "Owner can read all word comments" on public.word_comments;
create policy "Owner can read all word comments" on public.word_comments
for select to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Owner can update word comments" on public.word_comments;
create policy "Owner can update word comments" on public.word_comments
for update to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL')
with check ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Owner can delete word comments" on public.word_comments;
create policy "Owner can delete word comments" on public.word_comments
for delete to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');

grant insert, select on public.community_words to anon, authenticated;
grant update, delete on public.community_words to authenticated;
grant insert, select on public.word_comments to anon, authenticated;
grant update, delete on public.word_comments to authenticated;
