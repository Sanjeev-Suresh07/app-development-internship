# Tip Calculator

A bill and tip calculator built with Flutter. The results update while you type.

## Live demo

[Open in DartPad](https://dartpad.dev/?id=bdada992ed4a949af8e67e6d2475c52b&s=5)

## Screenshot

<img src="screenshot.png" alt="Bill of 1000 with a 10% tip split between 4 people, showing 275.00 per person" width="300">

## Features

- Text field for the bill amount, with a message for invalid input
- Slider for the tip percentage (0 to 30)
- Plus and minus buttons to split the bill, never below 1 person
- Live results with two decimal places, using `setState`

## How to run

1. Open [dartpad.dev](https://dartpad.dev) and create a new Flutter snippet.
2. Replace the sample code with the contents of [main.dart](main.dart).
3. Press **Run**.

## Test cases

All tests were run in DartPad.

| Input | Expected result | Status |
|-------|-----------------|--------|
| Bill 1000, tip 10%, 4 people | Total per person 275.00 | Passed |
| Bill 500, tip 15%, 3 people | Total per person 191.67 | Passed |
| Empty bill | All results 0.00 | Passed |
| Bill `abc` | Error message, all results 0.00 | Passed |
| Press minus at 1 person | Count stays at 1 | Passed |
