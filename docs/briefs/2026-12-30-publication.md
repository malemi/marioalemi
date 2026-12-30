# Publish Mario Alemi's website

## Intent

Publish the current handwritten personal HTML website at both `https://marioalemi.com/` and `https://www.marioalemi.com/`, and publish its source as a public open-source GitHub repository under `malemi/marioalemi`.

## Scope and constraints

- Use the existing host Caddy and existing Route 53 public zone for `marioalemi.com`, following the host's established site configuration pattern. Both names currently lack address records; the host already serves other subdomains.
- Serve only the two HTML pages and their two image assets from a dedicated publication directory. The repository and private downloads are outside the web root. No site framework, CSS, JavaScript, or new server process.
- Add only the two requested DNS names and a dedicated Caddy site route. Preserve existing DNS records, site routes, and services.
- Publish the repository publicly with a permissive source-code license. Personal text and photographs retain their respective copyrights. No credentials or downloaded podcast audio enter Git.

## Acceptance

- Both public names resolve to the Caddy host, work over verified HTTPS, and serve the current homepage, memorial page, and images.
- The public origin cannot serve Git metadata or project documentation. Other existing subdomain records remain intact.
- The GitHub repository is public, includes the source and license, and its default branch contains all intended commits.
- Document the production path, repeatable update command, verification, and rollback.

## Assumptions

The existing host IPv4 is 51.158.109.183 and Route 53 credentials are available through the existing operator profile. The public GitHub namespace is available. If either assumption fails, resolve from the actual service state before mutation.
