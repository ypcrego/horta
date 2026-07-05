# horta_app

A new Flutter project.

## Environment Setup (Required)

Before running the application, you must configure your local environment variables. The app relies on Supabase, and requires specific credentials to initialize.

1. **Copy the template file:**
   In the root of the project, duplicate the `.env.example.json` file and rename it to `.env.dev.json`.
   
   *Note: Do not commit `.env.dev.json` to version control.*

2. **Inject the credentials:**
   Open `.env.dev.json` and replace the empty string values with the actual `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` provided by the team or evaluator instructions.

3. **Run the App:**
   - **VS Code**: The provided `.vscode/launch.json` will automatically use this file. Just press F5.
   - **Android Studio / IntelliJ**: The provided run configuration will automatically use this file. Just run `main.dart`.
   - **CLI**: If running from the command line, use:
     ```bash
     flutter run --dart-define-from-file=.env.dev.json
     ```

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
