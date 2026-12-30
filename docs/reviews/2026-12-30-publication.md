# Public website publication verification

Date: 2026-12-30 UTC. Milestone M1 for the [publication plan](../execution-plans/2026-12-30-publication.md).

- Route 53 change `C07569113JLPXEPZYXTPV` is `INSYNC`. Both A records have address `51.158.109.183`, TTL 60. All four authoritative servers and public Cloudflare and Google resolvers return that address. The seven prior DNS records have an identical canonical JSON digest before and after the addition.
- Existing Caddy configuration validates. Its original bytes are unchanged before the appended dedicated import. Caddy is active; Let's Encrypt issued trusted certificates for both names after initial DNS propagation. Both origins return 200 with normal trusted TLS when resolved through public Cloudflare DNS-over-HTTPS (`curl --doh-url`). The host's pre-existing recursive resolver retains a temporary negative DNS cache. Public DNS and HTTPS are already verified independently of that cache.
- Both HTTPS origins serve byte-identical copies of `index.html`, `mario-alemi-sghembo.jpeg`, `olav-ullaland/index.html` and `olav-ullaland/olav-ullaland.png`. `.git/config`, `docs/active-context.md` and `LICENSE` return 404; port 80 redirects to HTTPS with 308. No additional repository files are in the served release directory.
- `johnny.marioalemi.com`, `vendocasa.marioalemi.com`, `sottocorno.marioalemi.com`, `capital.marioalemi.com`, and `nql8r.vc` each return HTTP 200 with trusted TLS, before and after publication.
- GitHub confirms `malemi/marioalemi` is public, defaults to `main`, and hosts the committed website and MIT source license. Remote `main` and local `HEAD` both pointed to `5745090a35abb2055c443fd517d09a14242ad8d4` at the deployment check. Subsequent documentation commits follow the same branch.

No unrelated site files or DNS records are changed. The single owned publication directory contains the deployed release; no previous release exists on this first deployment.
