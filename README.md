# Academic Portfolio

Static GitHub Pages site with a Supabase-backed shared portfolio and admin sign-in. Never add a Supabase service-role/secret key to this repository. The publishable key in `index.html` is intended for browser use; Row Level Security protects edits.

## Configure Supabase
1. Open the project dashboard: https://supabase.com/dashboard/project/ntjlekezacdziyhrcdvg
2. Go to **SQL Editor → New query**, paste `supabase-setup.sql`, then click **Run**. This creates the database table, access policies, and initial portfolio data.
3. Go to **Authentication → Users** and invite/create `gtwahirwa6@gmail.com`. Set your own strong password through Supabase's invitation flow. Do not send it in chat or commit it to GitHub. Confirm the account if prompted.

The site has no open registration. The database policy—not the hidden admin button—is the access control. Only the designated authenticated email can write. Public visitors can read the published portfolio.

## Publish with GitHub Pages
The repository is `Twahirwa6-stack/twahirwa.github.io`. In **Settings → Pages**, use **Deploy from a branch**, select `main` and `/(root)`, then save. Once the files are pushed, GitHub Pages will deploy the site. Since this repository is not named after the account `Twahirwa6-stack`, its URL is normally `https://twahirwa6-stack.github.io/twahirwa.github.io/`.

## Edit your portfolio
Open the published URL, choose **Admin login**, and sign in with the Supabase account. Update profile/contact details or add entries. Saved updates are shared with anyone who opens the public link. Do not put private information in the portfolio.
