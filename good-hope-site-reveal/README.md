# Good Hope website reveal (Monsta Media promo)

Vertical 1080x1920, 31s, with the Lyan voiceover (assets/vo/1-8.mp3, placed by src/vo.sh). `good-hope-site-reveal.mp4`.

| Time | Scene |
|---|---|
| 0-2.8s | Hook: broken old site, "GOOD HOPE'S OLD SITE WAS BROKEN." |
| 2.8s | "SO WE REBUILT IT FROM THE GROUND UP." |
| 3.6-12.6s | The real site (screen recordings, untouched) in a browser frame: Home, Reviews, Services, Our Story, Service Pages, Online Booking |
| 12.6s | 0.8s load (Largest Contentful Paint) |
| 14.8s | PageSpeed desktop: 90 / 94 / 100 / 92 |
| 17.85s | 0 broken links (full-site crawl) |
| 19.5s | 100% of new pages indexed (Search Console) |
| 22.2s | REAL CLIENT. REAL WEBSITE. BUILT BY MONSTA MEDIA. + credit: website by Monsta; Good Hope logo & branding not created by Monsta |
| 26-31s | Monsta end card: Free 10-minute brand review, link in bio |

Rebuild: `./src/prep.sh` (cut recordings into frames), then `./src/make.sh`
(with voiceover: `./src/vo.sh && VO=build/vo.wav ./src/make.sh`).
