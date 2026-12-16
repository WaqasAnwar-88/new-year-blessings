# New Year Blessings 2027

A standalone, mobile-friendly New Year greeting page with duas, Urdu blessings, poetry, fireworks, themes, and personalized share links.

## Music

The page starts the existing soundtrack at the **00:05** mark when the visitor opens the gift, so the first five seconds are skipped during playback.

To create a physically trimmed MP3, download the original soundtrack currently referenced in `index.html`, save it beside this README as `source-music.mp3`, install FFmpeg, then run `crop-music.bat`. The script removes the first five seconds and re-encodes at 96 kbps into `assets/background.mp3`. Update the audio source in `index.html` to the hosted cropped file if you later upload it to an audio host. The original source MP3 is large (about 163 MB), so it should not be committed to this repository.

## Publish with GitHub Pages

1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment**, select **Deploy from a branch**.
3. Select branch `main` and folder `/ (root)`, then click **Save**.
4. After the Pages deployment succeeds, the site should be available at:

   `https://waqasanwar-88.github.io/new-year-blessings/`

Personalized greeting example:

`https://waqasanwar-88.github.io/new-year-blessings/?n=Muhammad+Waqas+Anwar`
