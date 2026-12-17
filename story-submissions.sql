-- A Place Between: private story submissions with owner moderation.
-- Run in Supabase SQL Editor AFTER creating your Supabase project.
-- Replace the email below with the exact email used for your admin account.
create table if not exists public.story_submissions (
 id uuid primary key default gen_random_uuid(),
 title text not null check (char_length(title) between 1 and 100),
 pen_name text not null default 'Anonymous' check (char_length(pen_name)<=50),
 category text,
 body text not null check (char_length(body) between 30 and 12000),
 status text not null default 'pending' check (status in ('pending','approved','rejected')),
 created_at timestamptz not null default now()
);
alter table public.story_submissions enable row level security;
drop policy if exists "Anyone can submit a story" on public.story_submissions;
create policy "Anyone can submit a story" on public.story_submissions for insert to anon, authenticated with check (status='pending');
drop policy if exists "Public can read approved stories" on public.story_submissions;
create policy "Public can read approved stories" on public.story_submissions for select to anon, authenticated using (status='approved');
drop policy if exists "Owner can read all submissions" on public.story_submissions;
create policy "Owner can read all submissions" on public.story_submissions for select to authenticated using ((auth.jwt()->>'email')='YOUR_ADMIN_EMAIL');
drop policy if exists "Owner can update submissions" on public.story_submissions;
create policy "Owner can update submissions" on public.story_submissions for update to authenticated using ((auth.jwt()->>'email')='YOUR_ADMIN_EMAIL') with check ((auth.jwt()->>'email')='YOUR_ADMIN_EMAIL');
drop policy if exists "Owner can delete submissions" on public.story_submissions;
create policy "Owner can delete submissions" on public.story_submissions for delete to authenticated using ((auth.jwt()->>'email')='YOUR_ADMIN_EMAIL');
grant insert on public.story_submissions to anon, authenticated;
grant select on public.story_submissions to anon, authenticated;
grant update, delete on public.story_submissions to authenticated;
