# Student Records CRUD setup

This ZIP is based on burias_navigation_app(2).zip and preserves the original Dandelion UI and navigation.

1. In Firebase project `buriasdb`, enable Authentication > Sign-in method > Anonymous.
2. Confirm that the (default) Firestore database exists.
3. In Firestore Database > Rules, paste `firestore.rules` and click Publish. The Firebase console rules are not changed by unzipping this project.
4. Run `flutter pub get` and `flutter run -d chrome` in the project root.
5. Log in through your existing demo login, open Dashboard, then Manage Student Records.
6. Test Alex Santos / BSIT, Jamie Cruz / BSCS, and Morgan Reyes / BSIS. Update Alex to BSCS, cancel and then confirm Jamie deletion. Test empty input and persistence.

The demo login is separate from Firebase anonymous authentication. Clearing browser storage may result in a new UID and a different student collection.

Files changed: `lib/main.dart`, `lib/dashboard_page.dart`. Added: `lib/student_crud_page.dart`, `firestore.rules`, this README. `pubspec.yaml` and `lib/firebase_options.dart` were already present and were preserved.
