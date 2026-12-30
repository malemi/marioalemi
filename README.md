# Mario Alemi

Handwritten HTML personal website in the spirit of 1995.

Open `index.html` directly or run `python3 -m http.server 8000` for a local preview.

The website source code is available under the [MIT license](LICENSE). Personal text and photographs retain their respective copyrights. The CNA podcast audio retains its publisher’s copyright and is kept as a local asset outside Git.

## Production

The public website uses `marioalemi.com` and `www.marioalemi.com`. The existing Caddy service serves both names over automatic HTTPS. Their Route 53 A records point to the existing host at `51.158.109.183`, with a TTL of 60 seconds.

The published directory is `/srv/marioalemi/site`. It points to a dedicated release directory containing only the two HTML pages, their images, and the CNA podcast MP3. Caddy uses [the site configuration](deploy/marioalemi.caddy), installed at `/etc/caddy/marioalemi.caddy` and imported by `/etc/caddy/Caddyfile`. The repository and private downloads are outside the web root.

The audio link requires `audio/ai-with-ai-3-20.mp3` in the checkout. Obtain the publisher’s episode audio before the first publication from a new checkout:

```sh
mkdir -p audio
curl -fsSL https://traffic.libsyn.com/secure/aionai/AI_With_AI_RE_3.20_Final.mp3 -o audio/ai-with-ai-3-20.mp3
```

To publish a source update from the checkout:

```sh
sudo ./deploy/publish.sh
```

The command stages the five public files and atomically updates the `site` symlink. It reuses the unchanged MP3 from the current release via a hard link. Verify both domains after updating:

```sh
curl -fsS https://marioalemi.com/
curl -fsS https://www.marioalemi.com/olav-ullaland/index.html
```

If a content update fails verification, repoint `site` to the previous release directory. After verification, retain at most the immediately previous release for rollback and remove older releases. A first-publication rollback removes only the two A records, the dedicated Caddy site file and its import, and the owned publication directory. Validate the full Caddyfile before reloading the service. Existing site records and routes remain outside this site's ownership.

The public source repository is [malemi/marioalemi](https://github.com/malemi/marioalemi).
