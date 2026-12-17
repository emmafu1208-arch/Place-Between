-- A Place Between: editable website content
-- Run this in Supabase Dashboard -> SQL Editor.
-- Replace YOUR_ADMIN_EMAIL with the email address used for your Supabase admin login.

create table if not exists public.site_content (
  id text primary key check (id = 'main'),
  content jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

insert into public.site_content (id, content)
values ('main', '{
  "heroEyebrow":"For every in-between",
  "heroTitle":"A space to belong, become, and begin again.",
  "heroDescription":"A Place Between is a space for life''s transitions, challenges, and all the places we''re between. For the stories we carry, the identities we grow into, and the feeling of finding a little more room to be ourselves.",
  "introTitle":"You don''t have to have it all figured out.",
  "introParagraph1":"Somewhere between where we came from and where we''re going, there is a place for us to pause, reflect, and feel understood.",
  "introParagraph2":"Whether you''re finding your footing in a new country, growing into a new version of yourself, or simply navigating a season of change, you belong in the in-between, too.",
  "storyHeading":"Every journey holds a story.",
  "storyIntro":"There isn''t one way to find belonging. These are some of the experiences this space hopes to make room for.",
  "stories":[
    {"title":"Between Homes","description":"For the people who carry more than one place in their hearts, and are learning that home can mean many things."},
    {"title":"Growing Into Yourself","description":"For changing identities, unexpected questions, and the slow process of discovering who you are."},
    {"title":"Starting Somewhere New","description":"For unfamiliar beginnings, brave small steps, and the connections that make a new place feel less far away."}
  ],
  "storyNote":"Community stories will appear here as this space grows. No personal story should be shared without its author''s permission.",
  "quote":"You can belong to more than one place. You can be more than one thing.",
  "quoteCaption":"A reminder for the in-between",
  "wordsHeading":"A few things worth remembering.",
  "wordsIntro":"Keep what you need. Come back whenever you need a gentle reminder.",
  "words":["You are allowed to change.","Belonging can be plural.","Small steps still count.","You are not behind.","Your story does not need to look like anyone else''s.","You can make room for every part of yourself."],
  "resourcesHeading":"Somewhere to start.",
  "resourcesIntro":"A small collection of places to learn, reflect, and find support.",
  "resources":[
    {"title":"Learning for Justice","description":"Resources for identity, diversity, justice, and belonging","url":"https://www.learningforjustice.org/"},
    {"title":"UNHCR","description":"Learn about refugees, displacement, and finding safety","url":"https://www.unhcr.org/"},
    {"title":"TED: Identity","description":"Ideas and perspectives on what shapes who we are","url":"https://www.ted.com/topics/identity"}
  ],
  "aboutEyebrow":"About A Place Between",
  "aboutTitle":"Made for the in-between.",
  "aboutParagraph1":"A Place Between began with a simple thought: the spaces between places, languages, identities, and chapters of life deserve to be seen, too.",
  "aboutParagraph2":"This is a growing project for first-generation, 1.5-generation, and second-generation immigrants, and for anyone navigating change. A place to listen without judgment, find words for complicated feelings, and remember that you are not alone in figuring things out.",
  "closingEyebrow":"A place to return to",
  "closingTitle":"Wherever you are between, you are welcome here.",
  "closingDescription":"Take your time. Explore a story, find a resource, or simply stay for a moment.",
  "footerTagline":"A space for life''s transitions, challenges, and the place we''re between."
}'::jsonb)
on conflict (id) do nothing;

alter table public.site_content enable row level security;

drop policy if exists "Anyone can read site content" on public.site_content;
create policy "Anyone can read site content"
on public.site_content for select
to anon, authenticated
using (true);

drop policy if exists "Only site owner can insert site content" on public.site_content;
create policy "Only site owner can insert site content"
on public.site_content for insert
to authenticated
with check ((auth.jwt() ->> 'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Only site owner can update site content" on public.site_content;
create policy "Only site owner can update site content"
on public.site_content for update
to authenticated
using ((auth.jwt() ->> 'email') = 'YOUR_ADMIN_EMAIL')
with check ((auth.jwt() ->> 'email') = 'YOUR_ADMIN_EMAIL');

drop policy if exists "Only site owner can delete site content" on public.site_content;
create policy "Only site owner can delete site content"
on public.site_content for delete
to authenticated
using ((auth.jwt() ->> 'email') = 'YOUR_ADMIN_EMAIL');

-- Grant API roles the table privileges; RLS policies above still control which rows/actions are allowed.
grant select on public.site_content to anon, authenticated;
grant insert, update, delete on public.site_content to authenticated;
