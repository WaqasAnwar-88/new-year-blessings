# New Year Blessings 2027

A standalone, mobile-friendly New Year greeting page with duas, Urdu blessings, poetry, fireworks, themes, and personalized share links.

## Music

The page starts the existing soundtrack at the **00:05** mark when the visitor opens the gift, so the first five seconds are skipped during playback.

The page seeks to the 00:05 mark when playback starts, so visitors skip the first five seconds. To produce a physically trimmed MP3, download the original soundtrack referenced in `index.html`, place it beside this README as `source-music.mp3`, install FFmpeg, then run `crop-music.bat`. It creates `assets/background.mp3` by removing the opening five seconds and re-encoding at 96 kbps. To use that local file, upload `assets/background.mp3` to this repository and change the `<source>` in `index.html` to `assets/background.mp3`. The original source MP3 is about 163 MB and should not be committed.

## Publish with GitHub Pages

1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment → Source**, select **GitHub Actions**. The repository includes `.github/workflows/deploy.yml` to publish the root of `main` automatically.
4. After the Pages deployment succeeds, the site should be available at:

   `https://waqasanwar-88.github.io/new-year-blessings/`

Personalized greeting example:

`https://waqasanwar-88.github.io/new-year-blessings/?n=Muhammad+Waqas+Anwar`
