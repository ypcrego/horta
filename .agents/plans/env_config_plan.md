# Environment Configuration Plan (Option 1)

## Phase 1: Environment Files Setup
- [x] Create `.env.example.json` in the project root with the required Supabase keys (empty values) to serve as a template for other developers.
- [x] Create `.env.dev.json` with placeholder values (or exact values if provided by the user) for local development.
- [x] Modify `.gitignore` to include `*.env*.json` and `!*.env.example.json` to prevent accidental commits of secrets while keeping the template.

## Phase 2: Code Refactoring (`main.dart`)
- [x] Modify `lib/main.dart` to remove hardcoded fallbacks from `Supabase.initialize`.
- [x] Add strict validation in `lib/main.dart` to verify that `const String.fromEnvironment('SUPABASE_URL')` and `const String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY')` are not empty before initializing Supabase.
- [x] If variables are empty, instead of throwing a fatal error, gracefully catch this and `runApp()` a fallback `MaterialApp` that displays a clear, highly visible UI error screen explaining that `.env.dev.json` is missing.

## Phase 3: IDE Run Configurations
- [x] Verify the existence of the `.vscode` directory and create `.vscode/launch.json` to automatically inject `--dart-define-from-file=.env.dev.json` when running via VS Code.
- [x] Modify `.idea/runConfigurations/main_dart.xml` to include `--dart-define-from-file=.env.dev.json` in the `toolArgs` or `additionalArgs` for Android Studio/IntelliJ users.

## Phase 4: Documentation (`README.md`)
- [x] Update `README.md` with a prominent section explaining that they must copy `.env.example.json`, rename it to `.env.dev.json`, and inject the provided keys before running.

## Phase 5: Verification
- [x] User manually populates `.env.dev.json` with their actual credentials.
- [x] Run the application using the modified IDE run configuration.
- [x] Verify that the `ProviderException` is resolved and Supabase connects successfully.
