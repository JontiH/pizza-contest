# Pizza Contest

The site for a pizza tasting party, live at [pizzacontest.ca](https://pizzacontest.ca). Guests log in with an emailed code, sign up the pizza they're bringing, and at the party the site hands each guest one slice at a time to score from 0 to 10. Results are counted several ways (average, instant runoff, Schulze, Borda and others) and published afterwards.

It runs on Cloudflare Pages (static files plus Functions) with a D1 database, and sends login email through Resend. There is no build step and no dependencies to install.

`AGENTS.md` describes how the pieces fit together: the layout, the phases (`signup`, `tasting`, `closed`, `revealed`), the privacy rules and the deploy.

## Run it locally

```bash
docker compose up -d        # http://localhost:8788
docker compose down -v      # wipe the local database
```

Without `RESEND_API_KEY`, login codes are printed in the logs and filled in on screen. To get an admin, put `ADMIN_EMAILS=you@example.com` in `.dev.vars`.

## Deploy

Pushes to `main` run `.github/workflows/deploy.yml`, which applies the D1 migrations and deploys to Pages. `scripts/setup.sh` does the one-time setup (D1 database, secrets, domain). It needs a Cloudflare API token, which goes in a gitignored `.env`.

## Reusing it for another contest

Change these:

- `public/index.html`, `public/assets/home.css`, `public/assets/dancer.js`: title, date, link preview and the dancing slice.
- `lib/faq.js`: the shared FAQ.
- `public/assets/pizzas.js` and `public/assets/pizzas/`: pizza photos, keyed by database ID.
- `scripts/setup.sh`, `wrangler.toml`, `.github/workflows/deploy.yml`: Cloudflare account, project, database, domain and repo names.
- `lib/auth.js` and `lib/places.js`: the sender address and the geocoder user agent.
- The data model still says pizza (`pizzas` table, `platonic` and `non_platonic` categories, "Cheese" and "Not cheese" labels). Renaming those touches the migrations, `lib/` and the guest app.

The party details (date, address, buzzer, parking) live in the D1 `settings` table, not in the repo.
