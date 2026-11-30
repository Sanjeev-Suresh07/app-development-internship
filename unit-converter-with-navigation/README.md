# Unit Converter with Navigation

A multi-screen Flutter app that converts length, weight and temperature.

## Live demo

[Open in DartPad](https://dartpad.dev/?id=6d0575f55e3a2d420484d989acfeb12e&s=10)

## Screenshots

| Home menu | Length converter |
|-----------|------------------|
| <img src="home.png" alt="Home menu with Length, Weight and Temperature cards" width="260"> | <img src="converter.png" alt="1000 metres converted to 1.0000 kilometre" width="260"> |

## Features

- Home menu with a card for each converter
- Navigation to a converter screen with `Navigator.push`, and back with `Navigator.pop`
- One shared `ConverterPage`, reused for all three types and driven by data
- Dropdown menus for units and a swap button
- Messages for invalid input
- Results rounded to four decimals for display

| Type | Units |
|------|-------|
| Length | Metre, Kilometre, Centimetre, Mile |
| Weight | Kilogram, Gram, Pound |
| Temperature | Celsius, Fahrenheit, Kelvin |

## How to run

1. Open [dartpad.dev](https://dartpad.dev) and create a new Flutter snippet.
2. Replace the sample code with the contents of [main.dart](main.dart).
3. Press **Run**. The check results appear in the **Console** tab.

## Assertions used

The conversion functions are checked when the app starts. Each check prints `PASS` or `FAIL` and is also an `assert`.

| Check | Function |
|-------|----------|
| 1 km = 1000 m | `convertLength` |
| 100 cm = 1 m | `convertLength` |
| 1 mile = 1609.344 m | `convertLength` |
| 1 kg = 1000 g | `convertWeight` |
| 1 lb = 0.45359237 kg | `convertWeight` |
| 100 C = 212 F | `convertTemperature` |
| 32 F = 0 C | `convertTemperature` |
| 0 C = 273.15 K | `convertTemperature` |
