# Saarthi Learn

A responsive Flutter app for guided digital-learning practice.

## Run Locally

```sh
flutter pub get
flutter run -d chrome
```

## Deploy to GitHub Pages

This repo includes a GitHub Actions workflow at `.github/workflows/deploy-web.yml`.

After pushing to GitHub:

1. Open the repo on GitHub.
2. Go to **Settings > Pages**.
3. Under **Build and deployment**, set **Source** to **GitHub Actions**.
4. Push to the `main` branch.

The workflow builds Flutter Web with the correct GitHub Pages base path and deploys `build/web` automatically.
