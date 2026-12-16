# PlanetHack and PlanetHack-X deploy

PlanetHack has no dev branch. A push to `local` redeploys the Studio. A push to `main` redeploys the public page.

- PlanetHack `385f255`. `local` publishes the Studio onto `~/PlanetHack` and restarts `tuna-starlink.service` at http://127.0.0.1:8010/. It leaves `art/`, `.venv`, and `.env.local` alone, and it stops if that checkout has uncommitted tracked changes. `main` copies the public page to planethack.space. `feed.json`, `media/`, and Caddy stay put.
- PlanetHack-X `08387f6` copies the app to `/opt/planethack-x` and restarts `planethack-x.service`. The droplet uses the dev X app client id and secret, and its own Fernet key.
- This machine serves PlanetHack-X at http://127.0.0.1:8020/x/.

Sign-in works at both http://127.0.0.1:8020/x/ and https://planethack.space/x/. The droplet callback is https://planethack.space/x/api/auth/x/callback.

`DROPLET_HOST`, `DROPLET_SSH_KEY`, and `DROPLET_KNOWN_HOSTS` are set on TunaStarlink/PlanetHack and TunaStarlink/PlanetHack-X.
