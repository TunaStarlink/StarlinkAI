# Lab, stream, and PlanetHack-X

Short context for sessions. Live state still outranks this page. Check the host, the cluster, or the flow before acting on it.

## Where the work runs

Steven's main device, StarlinkAI, is the source of record. It runs the Twitch 24/7 Tuna Street stream near Starbase, on 4 screens. Screens 3 and 4 are recorded locally on the host of planethack.space.

Other layouts, for reference when a task is about how things operate:

- Kubernetes, from `ClouderaStreamingOperators` and `MiNiFi-Kubernetes-Playground`.
- NiFi in the cloud: `nifi-do` on DigitalOcean. That name is the deployment. It has no line in `repos.txt`.
- NiFi in the home lab: minikube cluster `cso-prod-1`.

## Names

`tuna-starlink-app` is being renamed PlanetHack. GitHub already serves that repo as [TunaStarlink/PlanetHack](https://github.com/TunaStarlink/PlanetHack); the old name redirects, and `repos.txt` clones it once, as `PlanetHack`.

## PlanetHack

The public site and the poster are different.

- https://planethack.space/ is the television. A push to `main` copies that page to the droplet. It does not generate and it does not post. It does not start `tuna-starlink`.
- The Studio is `tuna-starlink.service` on this machine, http://127.0.0.1:8010/. A push to `local` copies the Studio and restarts that unit. The restart reads `backend/.env.local` and does not change it.

`SCHEDULE_ENABLED` stays `false`. `true` arms a job at minute 0 of every second hour, America/New_York: the process generates a plate and posts it to `X_ACCOUNT_HANDLE`. `AUTO_PUBLISH` does not stop that job. Deploying the site, restarting the unit, or "turning the site on" does not set the flag and does not authorize a restart while the flag is true. If it is true, leave the unit alone and ask Steven.

A plate is posted only when Steven presses Post to X, or when a Generate he started has `AUTO_PUBLISH=true`, or when he has said to turn the scheduler on.

## PlanetHack-X

The first app built from this framework is PlanetHack-X. It gets its own repo, created later. It is not this repo, and it is not PlanetHack.

PlanetHack-X is a multi-user X developer app for Twitch streamers. Each streamer authorizes their own X account (OAuth 2.0 with PKCE) and their own Twitch account, and posts their own clips, made from Twitch clips or from live recordings, to their own X account.

### Hard rules

Strict compliance with X's Developer Policy and Automation Rules.

- A post only happens when that broadcaster presses a button, or types a broadcaster-only post command in chat.
- No autonomous posting, and no scheduled posting.
- No posting of someone else's content.
- No automated replies, likes, or follows.
- No duplicate content.
- No browser automation of X.

`streamers-app` and `x-loops` got the test account suspended. Both are disabled. They are reference repos only, and they stay out of `repos.txt`.

### Phase 1

Clipping starts from the in-channel Twitch chat bots. The custom NiFi Python processor is `TwitchChatListenerProcessor`, in private `TunaStarlink/streamers-do`, mirrored in `cldr-steven-matison/NiFi2-Processor-Playground`. `streamers-do` is in `repos.txt`; the clone needs credentials. Phase 1 needs the Twitch `clips:edit` scope and Helix Create Clip.

Load the `nifi-and-ai` skill before changing those processors or the flows around them.
