# New Year Blessings 2027

A standalone, mobile-friendly New Year greeting page with duas, Urdu blessings, poetry, fireworks, themes, and personalized share links.

## Music

The website uses the **complete original New Year soundtrack**. The current processing does not skip the first five seconds or reduce the recording to a short excerpt.

GitHub Actions downloads the source MP3 from the URL stored in `.github/workflows/prepare-music.yml`, then:

- keeps the full-length recording (about 67 minutes);
- creates a 4-second equal-power crossfade at the loop boundary so playback can repeat smoothly;
- re-encodes it as a 128 kbps stereo MP3 for a substantially smaller web asset;
- publishes the result as the `background-music-v2` GitHub Release asset.

The page requests audio metadata early rather than eagerly downloading the entire long recording, then starts playback from the gift-opening tap and fades the volume in smoothly. Browsers may require that user interaction before audio can play.

To create the same full-length looping file locally, place the original recording beside this README as `source-music.mp3`, install FFmpeg, and run `crop-music.bat`. The output is saved to `assets\background.mp3`.

## Publish with GitHub Pages

1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment → Source**, select **GitHub Actions**. The repository includes a deployment workflow to publish the root of `main` automatically.
3. After the Pages deployment succeeds, the site should be available at:

   `https://waqasanwar-88.github.io/new-year-blessings/`

Personalized greeting example:

`https://waqasanwar-88.github.io/new-year-blessings/?n=Muhammad+Waqas+Anwar`
