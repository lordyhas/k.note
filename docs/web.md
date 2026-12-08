# Web app (Cloudflare Pages)

Pushing to the `web-production` branch runs `.github/workflows/web.yml`, which:

1. runs the tests,
2. builds the web app (`flutter build web --release`, with `RECAPTCHA_SITE_KEY` when that
   secret is set),
3. creates the Cloudflare Pages project `knote` if it does not exist yet,
4. uploads `build/web/` to it with Wrangler as the production deployment.

The app is then served at `https://knote.pages.dev` (if that name is taken, Cloudflare
adds a suffix: the real address is shown in the run log and in the Cloudflare dashboard).
It can also be started by hand: Actions > Web > Run workflow.

The web app has its own branch, separate from `production`: merging into `production`
publishes an Android release, while a web-only fix (a responsive layout, say) only needs
`dev` merged into `web-production`. Create the branch once from `dev` or `production`:
`git push origin dev:web-production`.

The build runs on GitHub, not on Cloudflare, because Cloudflare's build machines have no
Flutter. The Pages project is therefore a "Direct Upload" project, not connected to Git.

The app uses path URLs without `#` (`/home`, `/home/tasks`): `main.dart` calls
`usePathUrlStrategy()`. Opening or reloading such a URL works because Pages serves
`index.html` for any path that is not a file, as long as the build has no top-level
`404.html` (Pages then treats the site as a single-page app). Do not add one to `web/`.
Old links with `#/` still open the app, on its home page.

## One-time setup

1. **Cloudflare API token.** Cloudflare dashboard > My Profile > API Tokens > Create
   Token > Custom token, with the permission *Account > Cloudflare Pages > Edit*.
2. **Account ID.** Shown in the dashboard (Workers & Pages, right column, or the
   account's overview page).
3. **Repository secrets:**

   | Secret | Content |
   |---|---|
   | `CLOUDFLARE_API_TOKEN` | the token from step 1 |
   | `CLOUDFLARE_ACCOUNT_ID` | the account ID from step 2 |
   | `RECAPTCHA_SITE_KEY` | optional, the reCAPTCHA Enterprise key for App Check ([security](security.md#app-check)) |

   `gh secret set CLOUDFLARE_API_TOKEN --repo lordyhas/k.note`
4. **Firebase Authentication.** After the first deployment, add the Pages address
   (`knote.pages.dev`, and any custom domain) under Firebase console > Authentication >
   Settings > Authorized domains, or Google sign-in fails on the site.
5. **API key restrictions.** If the web API key is restricted to HTTP referrers
   (Google Cloud console > Credentials), add `https://knote.pages.dev/*`.
6. **App Check.** If it is used on the web, add the domain to the reCAPTCHA Enterprise key.

A custom domain can be added later in Cloudflare (Pages project > Custom domains); repeat
steps 4 to 6 for it.
