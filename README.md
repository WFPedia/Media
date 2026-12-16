# WFPedia media

This repository contains the screenshots, maps, animations and videos used in [WFPedia’s Warframe guides](https://wfpedia.com/). Guide text and site components live in [WFPedia/Site](https://github.com/WFPedia/Site).

## Where to submit changes

Submit screenshots, maps and clips here in **WFPedia/Media**. Use a branch or fork and open a pull request against `main`. Once the media change is approved and merged, verify the live CDN URL before merging the corresponding guide change in [WFPedia/Site](https://github.com/WFPedia/Site).

Merging to `main` starts [Publish main](https://github.com/WFPedia/Media/actions/workflows/publish.yml). It forwards changed files to the production branch. Hosting then deploys the update separately. A green run confirms synchronization. Check the live URL to verify deployment. Changes under `.github/` stay here. Avoid CI-skip markers in commit messages. If a publish run is missed, a maintainer can run it again on `main`.

## Link an asset

Append the repository path to `https://cdn.wfpedia.com/`. Match the filename’s case, include the extension and encode spaces as `%20`. This Markdown embeds [the Index rewards table](index/IndexPoints.webp) in a guide.

```md
![The Index wagers, returns and point targets by risk level](https://cdn.wfpedia.com/index/IndexPoints.webp)
```

| Content | Folders |
| --- | --- |
| Community logos and site backgrounds | `logos/`, `bg/` |
| Aya and Endo | `aya-images/`, `Tech-aya/`, `endo-images/` |
| Credit farming and The Index | `credit-farms-images/`, `Lecta_Guide_Images/`, `index/` |
| Other guides and events | `perita/`, `stela/`, `Plague_Star/` |

## Contribute media

1. Choose the guide’s folder and a short, descriptive filename. Use lowercase extensions. The container serves WebP, PNG, GIF and WebM.
2. Check that you can share the media. Remove personal details from screenshots, audio tracks and metadata before committing. Compress large files and check that labels still read clearly on a phone. Review the staged files, including filenames, since the repository may contain more files than the server publishes.
3. Open a pull request with the asset path and a link to the guide or its pull request. Verify the new URL before switching the guide to it.

Existing paths may be embedded outside this site. Keep them working. The server allows browsers to cache successful media responses for 30 days, so use a new filename for an update readers need immediately.

## Preview locally

Run these commands from the repository root with Docker installed.

```sh
docker build -t wfpedia-media .
docker run --rm -p 127.0.0.1:8080:80 wfpedia-media
```

Open [the health check](http://127.0.0.1:8080/health) and [a sample image](http://127.0.0.1:8080/index/IndexPoints.webp). The first should return `ok`. The second should display the image. Directory listings are disabled. Missing files should return `404` with `Cache-Control: no-store`.

For older image links without an extension, Nginx tries `.webp`, `.png` and `.gif` in that order. Use the full `.webm` URL for videos. If you add a media format, update both [the build filter](.dockerignore) and [the Nginx routes](nginx.conf).
