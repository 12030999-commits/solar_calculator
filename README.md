# Solar System Calculator

A one-screen Flutter app that tells you what solar system your home needs, based on the appliances you use.

CSCI410 Mobile Application – Project 1  
Student: Reibal Breich (12030999) · Instructor: Dr. Bassel Dhaini

## What it does

1. Add your appliances (pick a common one or type your own) with watts, hours per day and quantity.
2. Choose the settings: peak sun hours, battery type, system voltage, panel size and backup days.
3. Press **Calculate** to see the daily consumption, number of panels, batteries and inverter size.

The app has no database: the appliances are kept in memory while the app is open.

## How it calculates

| Result | Formula |
|---|---|
| Daily energy (Wh) | sum of watts × hours × quantity |
| Panel power (W) | daily Wh ÷ (sun hours × 0.8) |
| Number of panels | panel power ÷ panel size, rounded up |
| Battery size (Wh) | daily Wh × backup days ÷ usable part (lithium 0.9, lead-acid 0.5) |
| Battery Ah | battery Wh ÷ system voltage |
| Inverter | total watts × 1.25, rounded up to 1, 2, 3, 5, 8 or 10 kVA |

## Project structure

```
lib/
  main.dart                    app start and theme
  app_colors.dart              all colors
  models/appliance.dart        appliance data + common appliances
  logic/solar_calculator.dart  all the formulas
  screens/home_screen.dart     the only screen
  utils/format.dart            number formatting
  widgets/                     section card, form, list row, settings, result card
test/
  solar_calculator_test.dart   checks the formulas
```

## Run it

```
flutter pub get
flutter run
```

Run the tests with `flutter test`.
