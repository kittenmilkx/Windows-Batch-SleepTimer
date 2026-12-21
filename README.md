# SleepTimer

A lightweight Windows shutdown timer written in Batch. Schedule an automatic PC shutdown using a simple command-line menu.

## Features

- Set a countdown in minutes, hours, or days.
- View the remaining time in hours, minutes, and seconds.
- Close the countdown window to stop the timer.
- Abort a pending Windows shutdown when Windows allows it.
- No third-party dependencies.

## Requirements

- Windows with Command Prompt (`cmd.exe`).
- Permission to shut down the computer.

## Usage

1. Download `SleepTimer.bat` from this repository.
2. Double-click the file to open the menu.
3. Choose minutes, hours, or days and enter a positive whole number.
4. Keep the window open until the countdown finishes.

To stop the countdown, close its window before it reaches zero. The cancellation menu calls `shutdown /a` and only applies to a pending Windows shutdown, not a countdown running in another window.

## Important notes

- This script shuts down the computer; it does not put it into sleep mode.
- Save your work before starting. The original shutdown command uses `/f`, which can force applications to close without saving.
- The countdown is approximate and depends on the running Command Prompt window. It is not a persistent scheduled task.
- Input validation is limited; enter only positive whole numbers.

## Project structure

```text
SleepTimer/
├── SleepTimer.bat
└── README.md
```

## License

No license has been selected yet. Add an appropriate license before distributing this project as open source.
