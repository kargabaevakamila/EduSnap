# EduSnap

A small offline photo journal for recording learning experiences. Built with Flutter using an AI-assisted workflow for the mobile app development workshop.

## Run

```sh
flutter pub get
flutter run -d chrome
```

Android and iOS project scaffolding is included. Native camera/gallery support depends on device permissions and platform availability; on web the picker may open a file chooser instead of a camera. Journal data (including encoded photos) is saved locally using SharedPreferences; no accounts or cloud backend are required. Browser storage is quota-limited, so use modest-sized images.

## Features

- Landing page and journal home with three initial sample entries
- Create, view, edit using the same form, and delete (including swipe)
- Required-field validation and unsaved-change confirmation
- Camera/gallery attachment, preview and removal
- English and Traditional Chinese interface, local persistence and storage usage
- Double confirmation for clearing journal content
- Custom teal camera/notebook logo, icons, responsive layout and version display

## MVC structure

`lib/models` contains the journal data model. `lib/pages` contains views and controllers in page-specific folders. Shared components live in `lib/components`, and local storage and translated strings are in `lib/utils`.

`flutter test` runs a basic navigation smoke test. `flutter analyze` checks the code. Device-specific behavior should be verified on actual devices before production use.
