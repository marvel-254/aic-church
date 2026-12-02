# AIC Church

The repository contains the existing Next.js church web app and the new native Flutter Android app in `mobile/`.

## Development

Run the web app with `npm ci --legacy-peer-deps && npm run dev`. Run the Android app with `cd mobile && flutter pub get && flutter run`.

CI checks the web app and Flutter app on pull requests and pushes to `master`, and saves a downloadable debug APK build artifact for each run. A successful push to `master` deploys the web app to Cloudflare Pages only after both checks pass. The Android download page is published separately to GitHub Pages at <https://marvel-254.github.io/aic-church/> and points to the APK attached to the latest GitHub Release.

## Releases

Use [Conventional Commits](https://www.conventionalcommits.org/) (for example, `feat: add sermon library`). Release Please opens a release PR with the version and `mobile/CHANGELOG.md` updates. Merging that PR creates a GitHub Release and builds the Android APK.

The release workflow needs these repository Actions secrets:

| Secret | Purpose |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | Base64-encoded Android upload keystore |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Signing key alias |
| `ANDROID_KEY_PASSWORD` | Signing key password |
| `CLOUDFLARE_DEPLOY_API_TOKEN` | Cloudflare Pages deployment token |
| `RELEASE_PLEASE_TOKEN` | Fine-grained GitHub token that lets release PRs trigger CI |

Set `CLOUDFLARE_ACCOUNT_ID` as a repository Actions variable. The deployment token needs permission to deploy to the `aic-church` Pages project. The Release Please token needs repository contents, issues, and pull request write permissions; it is required so Release Please-created PRs run the same CI as other PRs.

Keep the Android keystore and its passwords backed up securely; APK updates must keep using the same signing key. Never commit signing material or environment files.

The deployed web app also needs a Cloudflare Pages runtime secret with D1 edit access. After authenticating with Wrangler, configure it with `wrangler pages secret put CLOUDFLARE_API_TOKEN --project-name aic-church`. `wrangler.toml` sets the Pages output directory and Node compatibility flags.

For local credential handoff, use the ignored `.cloudflare.env` file for `CLOUDFLARE_DEPLOY_API_TOKEN`, `CLOUDFLARE_API_TOKEN`, `RELEASE_PLEASE_TOKEN`, `ANDROID_KEYSTORE_PATH`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, and `ANDROID_KEY_PASSWORD`. Do not commit or paste their values into chat.

GitHub Pages and the repository permission for Actions to create pull requests are configured. The account ID is configured as a repository Actions variable.
