# Threads and Traditions

Indian-wear **rental** website for the whole family — celebrations across the USA.
Single-file static site (`index.html`, images inlined). No build step.

## Host it free (pick one)

### GitHub Pages (free, from Git)
1. Create a repo, e.g. `threads-and-traditions`, and push `index.html` (+ this README) to `main`.
2. Repo → **Settings → Pages** → Source: *Deploy from a branch* → `main` / `/ (root)` → Save.
3. Live at `https://<username>.github.io/threads-and-traditions/` in a minute or two.
4. Custom domain later: Settings → Pages → Custom domain (domain itself is the only paid part).

### Vercel / Netlify / Cloudflare Pages (free, from Git)
- Import the same GitHub repo; framework preset: *Other/Static*; no build command; output directory: root.
- You get a free `*.vercel.app` / `*.netlify.app` / `*.pages.dev` URL, auto-deploy on every push.

## Where Supabase fits
Supabase is not a static-site host — it's the backend (Postgres database, auth, storage, edge functions).
Use it when the site needs real data, e.g.:
- `products` — rental catalogue (name, category, sizes, price_per_4_days, deposit, image_url)
- `bookings` — reservations (product_id, event_date, rental_days, size, customer, status)
- `customers` / auth — accounts and order history
- Storage bucket `product-images` — catalogue photos

The static front end above can then read products/bookings from Supabase via its JS client
(public anon key + Row Level Security policies). Free tier is enough to start.

## Notes
- Rental-only: no checkout/sales flow. Reserve flow collects event date, rental length (4/7/10 days), size.
- Brand colours: maroon `#5C1A24`, antique gold `#C9973F`, marigold `#E9A13B`, ivory `#FFF8EE`.
