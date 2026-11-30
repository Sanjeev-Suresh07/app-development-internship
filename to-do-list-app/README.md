# To-Do List App

A to-do list built with Flutter where tasks can be added, completed and deleted.

## Live demo

[Open in DartPad](https://dartpad.dev/?id=4c7d0ed726b3d0d827e380601f3ea82a&s=8)

## Screenshot

<img src="screenshot.png" alt="Five tasks with two completed and 3 left" width="300">

## Features

- Add tasks with the **Add** button or the Enter key
- Empty and blank tasks are ignored
- Checkbox to mark a task as done, which crosses it out
- Swipe a task left or right to delete it
- Counter of remaining tasks in the top bar
- Friendly message when the list is empty

## How to run

1. Open [dartpad.dev](https://dartpad.dev) and create a new Flutter snippet.
2. Replace the sample code with the contents of [main.dart](main.dart).
3. Press **Run**.

## How it is tested

| Step | Expected result |
|------|-----------------|
| Open the app | Empty-list message and `0 left` |
| Press Add with an empty field or only spaces | Nothing is added |
| Add five tasks | Five tasks and `5 left` |
| Complete two tasks | Both crossed out and `3 left` |
| Swipe away one unfinished task | Four tasks and `2 left` |
| Delete all remaining tasks | Empty-list message returns |
