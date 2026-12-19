# Flutter Developer Portfolio

A text-first Flutter web portfolio. The site uses local Fraunces and Inter
fonts, GoRouter path URLs, and a Bloc for the persisted theme preference.

## Run locally

Install Flutter stable with web support, then run

    flutter pub get
    flutter run -d chrome

## Check and build

    dart format lib test
    flutter analyze
    flutter test
    flutter build web --release --no-web-resources-cdn

The release output is in `build/web`.

## GitHub Pages

For a repository named `REPOSITORY`, build with

    flutter build web --release --no-web-resources-cdn --base-href /REPOSITORY/
    cp build/web/index.html build/web/404.html
    touch build/web/.nojekyll

Publish the contents of `build/web` to the Pages deployment root. The copied
404 page boots the Flutter app for direct visits to routes such as
`/REPOSITORY/about`. GitHub Pages may return HTTP 404 for these fallback
requests even though the app renders. For a custom domain at the root, use
`--base-href /` instead.

## Edit content

Edit `lib/data/site_data.dart` for links, projects, architecture and experience.
The angle-bracket values mark missing information. Replace the contact email
and its display label together, and update the LinkedIn URL. Replace the
published-app description, architecture details and store URLs. Fill in company
names, roles and dates for each experience entry. Architecture diagrams use
the layers and decisions in each project's data. Old writing URLs redirect to
/experience.
The home greeting lives in `lib/features/home/home_page.dart`.

Theme colors, typography and spacing live in `lib/core/theme/site_theme.dart`.
Font licenses are included in `assets/fonts`.
