# Token Usage Monitor

A lightweight macOS menu bar app for showing Claude Code and Codex token / usage status.

[中文版](./README.md)

## Project Note

This is a personal modified version of the original `Token Checker` project, customized mainly for Chinese users and personal use. The original project is distributed under the MIT License, and the original copyright notice is retained in [LICENSE](./LICENSE).

This version mainly changes:

- Chinese-first UI and documentation.
- Chinese, English, and Japanese UI language switching.
- A simplified menu bar display.
- Monochrome Claude / OpenAI icons.
- A lighter Codex query flow that avoids keeping extra child processes resident while idle.

## Features

- Shows Claude Code and Codex usage percentages in the macOS menu bar.
- Opens a compact detail panel with 5-hour usage, weekly usage, and reset time.
- Supports manual refresh.
- Supports Chinese, English, and Japanese UI languages.
- Uses a temporary Codex process: it starts during refresh, reads the usage data, then exits so no extra Codex child process stays resident while idle.

## Requirements

| Item | Requirement |
| --- | --- |
| macOS | 14 Sonoma or later |
| Swift | 5.9 or later |
| Claude Code CLI | authenticated with `claude login` |
| Codex CLI | authenticated with `codex login` |

If either Claude Code or Codex is unavailable, the other service can still work.

## Build

```bash
swift build -c release
```

To assemble a `.app` bundle, see `Scripts/build.sh`. Note that the script cleans and rebuilds the app bundle, so review it before running in your local environment.

## Usage

Log in from Terminal first:

```bash
claude login
codex login
```

Then launch the app. It reads credentials saved by the CLIs:

- Claude Code: reads `Claude Code-credentials` from macOS Keychain.
- Codex: calls `account/rateLimits/read` through `codex app-server`.

Click the menu bar item to open the detail panel. Use the gear button in the top-right corner to switch UI language.

## Uninstall

```bash
killall TokenChecker
defaults delete com.token-checker.app 2>/dev/null
```

## License

Distributed under the original project's [MIT License](./LICENSE). The original copyright notice and ccmeter attribution are retained.

"Anthropic", "Claude", "OpenAI", and "Codex" are trademarks of their respective owners. This software is not an official product of Anthropic or OpenAI and is not endorsed by either company.

## Acknowledgments

Thanks to otoham, the author of the original `Token Checker` project. This repository is a personal modified version based on that work.

## Disclaimer

This software is provided as is, without warranties of availability, accuracy, or safety. Use it at your own risk.
