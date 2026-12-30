---
doc_baseline_commit: 143a1ebf8a853ec8e266b019afbdaebe08cd82eb
doc_baseline_date: 2026-12-30
---

# Active context

<!-- doc-scope:start -->
Scope: Current repository state and open work.
<!-- doc-scope:end -->

## State now

The plain HTML personal homepage contains Mario's biography, profile links, and four project sections: The evolution of complexity, PA2S, Investing, and 124. PA2S includes the agents' description and a note on their exchange. Investing links to capital.marioalemi.com. The 124 cold brew coffee section links to drink124.com and an Olav Ullaland memorial page showing a local PNG and caption. The CNA podcast section links to the publisher's episode page and a locally served MP3 of the episode. Google Scholar links to a publication search for Mario Alemi.

The website is publicly available on https://marioalemi.com and https://www.marioalemi.com over trusted HTTPS. The existing Caddy host serves an isolated release of the two HTML pages, two images, and the podcast MP3. The audio source is a local asset excluded from Git. Route 53 contains the two A records. The public source repository is https://github.com/malemi/marioalemi with MIT-licensed code. [Production instructions](../README.md) describe updates and rollback.

## Unresolved

- A direct Google Scholar profile URL has not been verified.

## Next

- Update the Scholar link if a direct profile URL becomes available.
