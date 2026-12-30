---
status: completed
---

# Public website deployment

Approved brief: [Publication](../briefs/2026-12-30-publication.md).

## Milestone M1 — Publish and verify the site and repository

1. Add a dedicated Caddy site file for the apex and `www`, with the same static root at `/srv/marioalemi/site`. Add a small publish command that stages an explicit allowlist of the two HTML files and two corresponding images in a root-owned release directory and switches the serving symlink atomically. Keep the repository outside that root. Use no new server process and no client-side dependencies.
2. Install the static files and dedicated Caddy configuration. Append only the new import to the existing host Caddyfile. Validate the complete Caddy configuration before reloading. Existing routes and service files are outside the edit scope.
3. Create two A records in the existing public Route 53 zone, pointing at the server's confirmed IPv4 `51.158.109.183`, TTL 60. Use `CREATE` to avoid overwriting concurrent records. Keep all other records unchanged. Let existing Caddy automatic HTTPS provision certificates for both names.
4. Add MIT licensing for source code, retaining the respective copyright for personal copy and photographs. Create public `malemi/marioalemi` and push the source branch once the intended tracked inventory is verified. Public publication does not include credentials or the locally downloaded podcast.
5. Verify public IPv4 DNS and trusted HTTPS for both hostnames, homepage and memorial content and image bytes, and 404 for repository internals. Verify unchanged other site responses and relevant DNS records. Check the GitHub repository visibility, branch and commit. Record the actual result in the deployment documentation. Review the milestone before closure.

## Rollback

For content updates, retain the immediately previous static release until verification and use its symlink for rollback. For first publication, remove only the two exact A records if necessary, remove the new Caddy import and site file, validate and reload, and remove the owned publication directory. Rollback must preserve the previous unrelated site routes and DNS records. Fix recoverable errors rather than rolling back a healthy deployment. The Git repository remains available as authorized by the operator.

## Dependencies and ownership

The lead owns local website/deployment files, the dedicated Caddy configuration and two DNS records. The existing public Route 53 zone, Caddy service and GitHub account are available. No additional services or other project repositories are edited.
