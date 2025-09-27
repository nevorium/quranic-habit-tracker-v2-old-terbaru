# Task Todo: Fixing Project Errors

This document outlines the steps to resolve the errors in the `quranic_habit_tracker` project.

## Sprint 1: Initial Setup and Scaffolding

- [x] **1. Correct Project Name in `widget_test.dart`**
- [x] **2. Create Missing Files (`app_router.dart`, `notification_service.dart`)**
- [x] **3. Resolve `appRouterProvider` in `app.dart`**
- [x] **4. Resolve `NotificationService` in `main.dart`**
- [x] **5. Initial Dependency Update with `flutter pub get`**
- [x] **6. Correct Widget Name in `widget_test.dart` (`MyApp` -> `QuranicHabitTrackerApp`)**

---

## Sprint 2: Resolving Dependency and Type Errors

- [x] **1. Clean Project Cache**
    - **Action:** Run `flutter clean` to remove any potentially corrupted cache.

- [x] **2. Re-fetch Dependencies**
    - **Action:** Run `flutter pub get` to ensure a clean slate for project dependencies.

- [x] **3. Fix `CardTheme` Type Mismatch**
    - **Issue:** The `ThemeData` constructor expects a `CardThemeData` object, but it was receiving a `CardTheme` widget.
    - **Action:** Corrected the implementation in `lib/app/theme/app_theme.dart` by replacing `CardTheme(...)` with `const CardThemeData(...)`.

- [x] **4. Remove Unused Import**
    - **Issue:** The file `test/widget_test.dart` contained an unnecessary import for `main.dart`.
    - **Action:** Removed the unused import directive to clean up the code.

- [x] **5. Final Project Review**
    - **Action:** All identified errors have been addressed. The project should now be in a clean, runnable state.
