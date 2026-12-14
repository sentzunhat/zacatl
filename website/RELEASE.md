# Website release configuration

The current website source is a local review preview. No public Zacatl marketing host has been approved in this repository.

Run `./website/build.sh` for the local preview. Run `sh website/test-build.sh` to check preview and release safeguards. It retains `noindex, nofollow`, lets crawlers fetch the page so they can see that directive, and emits no canonical URL, sitemap, or social image URL.

For a release candidate, set `ZACATL_SITE_URL` to the specifically approved HTTPS site root. The build rejects localhost, loopback IPv4, `development.zacatl.online`, and DigitalOcean preview hosts. It then generates an absolute canonical URL, absolute Open Graph and Twitter PNG URLs, an indexable robots file, and a one-page sitemap. `ZACATL_OUTPUT_DIR` may point the candidate to a separate review directory.

Example for a local configuration test only:

```sh
ZACATL_SITE_URL=https://zacatl.example.test \
ZACATL_OUTPUT_DIR=/tmp/zacatl-release-config-test \
./website/build.sh
```

The synthetic `.test` host is not a release recommendation and must never be deployed. The build rejects synthetic hosts when writing the default `website/build/`; tests must use a separate output directory. Before producing a public candidate, verify the approved host, HTTPS ownership, and actual deployed asset URL. A build does not deploy the site.

`zacatl-card.png` is a 1200×630 raster render of the editable, approved `zacatl-card.svg`; the build ships both. To regenerate it with librsvg, run `rsvg-convert --format=png --width=1200 --height=630 --output=website/zacatl-card.png website/zacatl-card.svg` from the repository root. Preview output does not advertise either as a social image because it has no public base URL.
