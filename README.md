# Tip Calculator

**Name:** RON AUDEMAR ROBLES
**Lab:** MOBPROG Lab 01b, Hello Flutter: Tip Calculator

A Flutter app that works out the tip and the total for a bill at 10%, 15% or 20%.

![Tip Calculator with a 500 bill at 15%](screenshots/tip_calculator.png)

## Features

- Bill amount field with a number keyboard
- 10%, 15% and 20% buttons (SegmentedButton)
- Tip and total update right away and always show two decimals
- Shows "Enter a valid amount" when the bill is empty or not a number
- Material 3 theme made with `ColorScheme.fromSeed`

## Run it

```
flutter pub get
flutter run -d chrome
```

## Check it

```
flutter analyze
flutter test
```
