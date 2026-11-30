# AI Usage Log

**Project:** Hotel Reservation App — TMA3084 Software Engineering Laboratory, Lab Exercise 6

This log records AI assistance used while building the App. Each entry states the prompt given, what the tool proposed, and which suggestions were accepted or rejected, with reasons.

# Amirul (103295)
## Widget Tests & Coverage for `BookingFormPage` (`AC1`–`AC4`) 

- **AI Tool:** Gemini
- **Prompt Used:**
  > "Debug and complete `test/booking_form_test.dart` for `BookingFormPage` (`lib/rooms/booking_form_page.dart`) across acceptance criteria `AC1`–`AC4`, resolve the `material_ui` localization error in tests, run `flutter test --coverage`, and format the AI log and test log."

- **Generated Suggestions:**
  - Updated `test/booking_form_test.dart` to import `package:material_ui/material_ui.dart` and pass `GlobalMaterialLocalizations.delegates` into `MaterialApp` inside `_buildTestApp()` so `material_ui`'s `TextField` / `TextFormField` widgets find their localization scope during tests.
  - Passed a `RoomItem` instance into `BookingFormPage(room: sampleRoom)` and aligned widget keys (`guestName`, `guestEmail`, `checkIn`, `checkOut`, `bookNow`), validation assertions (`'Guest name is required'`, `'Enter a valid email'`, `'Check-out must be after check-in'`), and snackbar text (`'King Room reserved for 2 nights.'`).
  - Replaced the simple day-tap helper with `_selectDate` using `initialPickerDate` and `targetDate` to step forward (`'Next month'`) or backward (`'Previous month'`) across months as needed.
  - Updated `AC3` to select day `10` in a month where day `10` is valid and reuse that date for check-out, and awaited `pumpAndSettle()` after tapping `'bookNow'` in `AC4` before asserting the `SnackBar`.

- **Accepted Changes:**
  - Using `package:material_ui/material_ui.dart` with `GlobalMaterialLocalizations.delegates` in `_buildTestApp()` so all four widget tests (`AC1`–`AC4`) mount and pass cleanly.
  - Using the bidirectional `_selectDate` helper and matching keys/assertions in `test/booking_form_test.dart`.
  - Recording the passing test run and coverage results in `LOGTEST.md`.

- **Rejected Changes:**
  - Relying solely on `package:flutter/material.dart`'s `MaterialApp` / `Localizations` setup while `BookingFormPage` uses `package:material_ui/material_ui.dart`, which still triggered `No MaterialLocalizations found` from `material_ui`'s internal localization check.
  - Changing `lib/rooms/booking_form_page.dart` away from `package:material_ui/material_ui.dart` when keeping `material_ui` in the test setup solved the localization issue directly.
  - Initial `AC3` date setup without backward month navigation when rolling over a month boundary.

- **Reasons for Decisions:**
    - `BookingFormPage` requires a non-null `RoomItem` (`room`) and defines specific keys (`guestName`, `guestEmail`, `checkIn`, `checkOut`, `bookNow`) and validation/snackbar strings that must match for `find.byKey` and `find.text` assertions to succeed.
    - Because `showDatePicker` sets `firstDate` to today and defaults check-out's initial date to the day after check-in, explicit month navigation (`Next month` / `Previous month`) prevents unintended month shifts during `AC3` and `AC4`.
    - Running `flutter test --coverage` after fixing `AC3` and `AC4` verified all four acceptance tests pass and increased `BookingFormPage` line coverage from `58.3%` (`56/96`) to `99.0%` (`95/96`).[cite: 2, 3, 4, 5, 6, 7, 8]

# Darrel Deo (106946)
## Room list split and booking-form cleanup – Codex

- **AI Tool:** ChatGPT Codex
- **Prompt Used:**
  > "Refactor this room_list_page.dart file because it has become too large and difficult to maintain."
  >
  > "remove the number of person, extras and room view from the rooms page"
  >
  > "now remove the unnecessary file on my part"

- **Generated Suggestions:**
  - Split `lib/room_list_page.dart` into `lib/rooms/`: `models/room_item.dart`, `data/sample_rooms.dart`, `utils/stay_dates.dart`, `widgets/room_card.dart`, `room_list_page.dart`, `booking_form_page.dart`, and a `rooms.dart` export. Point `main.dart` and the dashboard at `rooms/rooms.dart`.
  - Leave a one-line `export 'rooms/rooms.dart';` in the old `lib/room_list_page.dart`.
  - Earlier in the same session, add adults and children sliders, extras checkboxes, and a room-view choice on the booking form, with `booking_preferences.dart` and `count_slider.dart`.

- **Accepted Changes:**
  - The `lib/rooms/` split, with the same room cards, date validation, and booking confirmation.
  - Deleting `lib/room_list_page.dart` after confirming nothing still imported it.
  - Removing the guest count, extras, and room view from `BookingFormPage`, and deleting `booking_preferences.dart` and `count_slider.dart`. The form still asks for name, email, check-in, and check-out.

- **Rejected Changes:**
  - Keeping the slider, extras, and room-view widgets on the booking form.
  - Keeping the empty re-export file at `lib/room_list_page.dart`.
  - Removing those same controls from `dashboard_page.dart`, which is a separate page and still used after sign-in.

- **Reasons for Decisions:**
  - The original file mixed the room model, the list screen, the booking form, and the preference widgets, so splitting them by role keeps the screens easier to maintain without changing behaviour.
  - The preference controls were removed because they were not wanted on the rooms booking form. Their widget files were then unused.
  - The dashboard reservation card was left as it is because it belongs to the dashboard page, not the room list.
  - Because `BookingFormPage` imports `package:material_ui/material_ui.dart`, `material_ui`'s `TextField` checks its own localization context; providing `material_ui`'s `MaterialApp` with `GlobalMaterialLocalizations.delegates` in `_buildTestApp()` resolves the error without altering production widget behavior.
  - Explicit forward/backward month navigation in `_selectDate` keeps `AC3` and `AC4` deterministic across month boundaries.

---

# Ellyanaironie (106980)
## Matching the team themes

- **AI Tool:** Claude
- **Prompt Used:**
  > "Match the theme to my code and make it consistent: [app_theme full file pasted]"

- **Generated Suggestions:**
  - Replace the plain blue colors with `AppTheme` colors, the brand gradient, and the shared radius values.
  - Let the button take its style from the theme’s `ElevatedButton`.
  - Add routeName = `/dashboard`’, to make it consistent.
  
- **Accepted Changes:**
  - All above.
  
- **Rejected Changes:**
  -The original theme before using `app_theme.dart`.

- **Reasons for Decisions:**
  - To make sure the app theme are consistent.
  - 
## Connecting the page and fixing errors

- **AI Tool:** Claude
- **Prompt Used:**
  > "Connect my page and help me with the errors:[compile errors from dashboard page.dart]"

- **Generated Suggestions:**
  - A `main.dart` that registers `/signup`, `/login`, `/dashboard` and `/rooms` and uses `AppTheme.light`
  - Explained that the “route is not registered” message means`/dashboard` was missing from `main.dart`.

- **Accepted Changes:**
  - All above.

- **Rejected Changes:**
  -No rejected changes.

- **Reasons for Decisions:**
  - To make sure that each page could interact with one another.


