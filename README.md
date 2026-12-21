# Course Spaces

**A bilingual Flutter web application for preparing academic course specifications.** Organize course information, learning outcomes, teaching strategies, assessment details, and resources, then generate course documents in Arabic or English.

## CMS interface showcase

[View the portfolio case study](https://omarsaidkamel.github.io/projects/course/) · [Arabic case study](https://omarsaidkamel.github.io/ar/projects/course/) · [Detailed showcase](docs/CMS-SHOWCASE.md)

The screenshots below document the **newer local CMS iteration**, using the application’s Flutter widgets with synthetic demo accounts, courses and aggregate student results. The client is presented anonymously. The existing tracked application source remains the earlier course-specification implementation; these images do not imply a source-code upgrade or a public live backend.

![Assigned course workspace with synthetic data](docs/screenshots/course-courses.jpg)

![Arabic course specification with synthetic data](docs/screenshots/course-specification-ar.jpg)

![Course-report statistics using synthetic results](docs/screenshots/course-statistics.jpg)

[Setup](#setup) · [Example workflow](#example-workflow) · [Source map](#source-map)

## Main capabilities

- Arabic and English course-specification forms.
- Structured course information and learning-outcome tables.
- Teaching, assessment, and learning-resource sections.
- Course listing and editing flows backed by HTTP requests.
- Browser-based PDF generation, with Arabic fonts bundled in the project.
- Separate Arabic and English document-layout implementations.

## Architecture and scope

```text
Flutter form / course list
          |
          +-- HTTP requests --> external PHP endpoints
          |
          +-- document layouts --> browser download
```

The Dart package is named `coursespecs`. `pubspec.yaml` requires Dart `^3.5.3` and includes GetX, HTTP, HTML-to-PDF widgets, and Google Fonts. The PDF implementation also uses browser APIs (`dart:html`), so **Chrome/web is the documented development target**.

The PHP server implementation is not included in this repository. Endpoint URLs are currently embedded in [`lib/main.dart`](lib/main.dart), and opening the form initiates a course-fetch request. Configure your own local or staging service **before launching the application**. Do not use the checked-in institutional service as a disposable demo database. The local UI access checks are not a substitute for server-side authentication and authorization.

## Setup

You need Flutter with a Dart version compatible with the manifest, Git, Chrome, and an authorized backend implementing the expected requests and JSON responses.

```bash
git clone https://github.com/omarsaidkamel/Course_spaces.git
cd Course_spaces
flutter doctor
flutter pub get
```

Before running:

1. Inspect the endpoint variables and HTTP functions in `lib/main.dart`, including `connectPath`, `basicInformationPath`, `ctVSAllPath`, and `ctVSAllPath1`.
2. Replace the service URLs with your own development endpoints. The current app does not implement an environment-variable or `--dart-define` switch for these URLs.
3. Match the server's JSON contract to the models in `lib/`; configure CORS for your development origin when running in a browser.
4. Use sample course data and development-only access values. Keep real student, staff, and institutional records out of screenshots and test submissions.

Then launch:

```bash
flutter run -d chrome
```

## Example workflow

With your development backend configured:

1. Choose the form language (Arabic or English).
2. Create a sample course, such as **Introduction to Programming**.
3. Complete the basic information and add a learning outcome such as **Explain variables and control flow**.
4. Fill the teaching strategies, assessment, and resource sections.
5. Save to your development backend, reopen the course from the list, and check the entered values.
6. Generate the document and review the browser's PDF download, including Arabic text direction and page layout.

These are example inputs, not a preloaded course or a promise that the external service is available.

## Source map

| Path | Purpose |
| --- | --- |
| [`lib/main.dart`](lib/main.dart) | Entry point, forms, list flow, and service calls |
| [`lib/print_screen_ar.dart`](lib/print_screen_ar.dart) | Arabic PDF generation |
| [`lib/print_screen_en.dart`](lib/print_screen_en.dart) | English PDF generation |
| [`lib/word_ar.dart`](lib/word_ar.dart) / [`lib/word_en.dart`](lib/word_en.dart) | Language-specific document code |
| [`lib/word_design_ar/`](lib/word_design_ar/) | Arabic page layouts |
| [`lib/word_design_en/`](lib/word_design_en/) | English page layouts |
| [`assets/font/`](assets/font/) | Bundled Cairo fonts |
| [`pubspec.yaml`](pubspec.yaml) | Dependencies and assets |

## Development checks and troubleshooting

```bash
flutter analyze
```

- **Course list stays empty / request fails:** inspect the development endpoint, response body, and browser network console; verify CORS and HTTPS compatibility.
- **Native build reports browser-library errors:** use the web target; the PDF code imports `dart:html`.
- **PDF output looks wrong:** check both language layouts and the declared font assets with a small sample course first.

Setup instructions were checked against repository files. Backend connectivity, a fresh build, and generated-document rendering were not tested as part of this documentation update.

## Screenshot scope

See the [CMS interface showcase](#cms-interface-showcase) and [capture notes](docs/CMS-SHOWCASE.md). All visible names, addresses and numerical results are synthetic. Client branding and production service addresses are excluded from the published showcase.
