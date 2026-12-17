# A Place Between

A warm, story-centered community website for people navigating transitions, identity, belonging, and life between cultures.

## Pages

- `index.html` — Homepage, including the handwritten-style letter, mission statement, and Our Story introduction.
- `stories.html` — Community stories, private submission form, and approved stories.
- `words-for-you.html` — Encouragement and reflections.
- `resources.html` — External resources and links.
- `about.html` — Full project story and mission.
- `admin-stories.html` — Private story moderation dashboard.

## Images and fonts

The design uses editorial-style photography from Unsplash image URLs and Google Fonts. An internet connection is required for those external assets.

## Enable story submissions (Supabase)

The front-end and moderation dashboard are in place, but submissions will not work until you connect a Supabase project.

1. Create a Supabase project.
2. In Supabase **SQL Editor**, run the contents of `story-submissions.sql`.
3. In that SQL file, replace `YOUR_ADMIN_EMAIL` with the email address you will use to sign in to the site's admin dashboard. Run the SQL after replacing it.
4. In Supabase **Authentication → Users**, create your admin user and set a strong password.
5. Open **Project Settings → API** and copy the Project URL and the publishable (or anon) key.
6. Put those two public values in `supabase-config.js`. Do not put a `service_role` key in a public file.
7. Publish the site with GitHub Pages. The story form is at `stories.html#share`; the private review dashboard is `admin-stories.html`.

Submissions are inserted with a `pending` status. The public page only reads approved stories. The dashboard requires Supabase sign-in, and row-level security limits moderation to the configured admin email.

## Important privacy note

Tell contributors not to include identifying information about themselves or other people. Review every story before approving it. This is a community project, not a confidential counseling service; avoid inviting people to share sensitive details they would not want stored online.

## GitHub Pages

In the repository settings, enable **Pages** and publish from the `main` branch, root folder. The website URL will use the repository's GitHub Pages address.
