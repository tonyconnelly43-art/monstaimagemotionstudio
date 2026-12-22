# Good Hope website reveal (Monsta Media promo)

Vertical 1080x1920, 29s. `good-hope-site-reveal.mp4`.

| Time | Scene |
|---|---|
| 0-2.8s | Hook: broken old site, "GOOD HOPE'S OLD SITE WAS BROKEN." |
| 2.8s | "SO WE REBUILT IT FROM THE GROUND UP." |
| 3.6-12.6s | The real site (screen recordings, untouched) in a browser frame: Home, Reviews, Services, Our Story, Service Pages, Online Booking |
| 12.6s | 0.8s load (Largest Contentful Paint) |
| 14.8s | PageSpeed desktop: 90 / 94 / 100 / 92 |
| 17.4s | 0 broken links (full-site crawl) |
| 19.4s | 100% of new pages indexed (Search Console) |
| 21.6s | REAL CLIENT. REAL WEBSITE. BUILT BY MONSTA MEDIA. + credit: website by Monsta; Good Hope logo & branding not created by Monsta |
| 24-29s | Monsta end card: Free 10-minute brand review, link in bio |

Rebuild: `./src/prep.sh` (cut recordings into frames), then `./src/make.sh`
(add voiceover: `VO=assets/vo.mp3 SKIP_RENDER=1 ./src/make.sh`).
