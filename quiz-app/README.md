# Quiz App

A 10-question multiple-choice quiz about Flutter and Dart basics.

## Live demo

[Open in DartPad](https://dartpad.dev/?id=879986424b7486dcb31837b6001f1ad7&s=12)

## Screenshots

| Answer feedback | Results screen |
|-----------------|----------------|
| <img src="question.png" alt="A question after answering, with answer colours" width="260"> | <img src="results.png" alt="Results screen showing the final score" width="260"> |

## Test results

Tested in DartPad.

| Test | Result |
|------|--------|
| All answers correct | 10 / 10, passed |
| Mixed answers | Scores such as 7 / 10 and 6 / 10, passed |
| Correct answer turns green, wrong choice turns red | Passed |
| Tapping again after answering changes nothing | Passed |
| **Try again** resets the score and returns to question 1 | Passed |

## Features

- `Question` model with a separate list of questions
- Progress bar, question number and live score
- Correct answers shown in green and wrong choices in red, with an icon and a message
- Options are disabled after answering, so a question is scored only once
- Results screen with a score out of 10, a message and a **Try again** button

## How to run

1. Open [dartpad.dev](https://dartpad.dev) and create a new Flutter snippet.
2. Replace the sample code with the contents of [main.dart](main.dart).
3. Press **Run**.

## Questions

| # | Question | Options | Correct answer |
|---|----------|---------|----------------|
| 1 | Which programming language does Flutter use? | Java, Dart, Kotlin, Swift | Dart |
| 2 | Which function is the starting point of every Dart app? | start(), run(), main(), init() | main() |
| 3 | Which function puts the first widget on the screen? | runApp(), showWidget(), build(), setState() | runApp() |
| 4 | Which widget arranges its children from top to bottom? | Row, Column, Stack, Center | Column |
| 5 | Which widget arranges its children side by side? | Column, Center, Padding, Row | Row |
| 6 | Which method redraws a screen after its data changes? | setState(), refresh(), reload(), update() | setState() |
| 7 | Which kind of widget can hold data that changes? | StatelessWidget, ConstWidget, StatefulWidget, FixedWidget | StatefulWidget |
| 8 | Which keyword marks a value that is fixed when the code is compiled? | var, const, late, new | const |
| 9 | Which method turns text into a decimal number, or null if it fails? | double.parse, double.convert, double.read, double.tryParse | double.tryParse |
| 10 | Which method opens a new screen on top of the current one? | Navigator.push, Navigator.pop, Navigator.back, Navigator.close | Navigator.push |
