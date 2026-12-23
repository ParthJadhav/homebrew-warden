# Warden: lock your Mac's keyboard and trackpad, keep the screen on

[Warden](https://www.getwarden.org/) is a macOS menu bar app that blocks keyboard, mouse, and trackpad input while your screen stays visible and your work keeps running. Unlock with Touch ID or your Mac password.

It's made for walking away from a Mac that's still working: Claude Code, Codex, or Cursor mid-run, a long build, a render, or a training job you want to watch.

![A Mac locked by Warden. The desktop is still visible, with a message from Claude Code saying all tests passed.](https://www.getwarden.org/media/agent-update.png)

## Install

```bash
brew install --cask ParthJadhav/warden/warden
```

Or [download the DMG](https://www.getwarden.org/download). Warden needs macOS 15.2 or later. It's free for 7 days, then $8.99 once for up to 3 Macs. There's no subscription.

This repository holds the Homebrew cask. Warden itself is not open source.

## What it does

- Blocks keyboard, mouse, trackpad, and gesture input on every connected display
- Keeps the screen visible, with adjustable blur if you want some privacy
- Unlocks with Touch ID or your Mac password, never with a shortcut alone
- Can keep the Mac awake while locked, and with the lid closed on supported Macs
- Shows messages from Claude Code, Codex, or any script on the lock screen
- Has no telemetry. It goes online to activate and check your license, and for updates

## Show Claude Code messages on the lock screen

In Warden's settings, open **Lock Screen** and turn on **Allow scripts and agents**. That installs the `warden` command:

```bash
warden say --title "Claude Code" --level success "Tests passed"
warden say --id build --progress 0.5 "Halfway done"
warden lock
warden status
```

There is no unlock command. The [setup guide](https://www.getwarden.org/blog/claude-code-notifications-mac-lock-screen) has the Claude Code hooks to copy.

## Common questions

**Will Claude Code keep running if I lock my Mac?**
Yes, as long as the Mac stays awake. The macOS lock screen hides the run; Warden keeps it visible. [Full answer](https://www.getwarden.org/for-claude-code).

**Is Warden a replacement for the macOS lock screen?**
No. It stops accidental and casual input while you step away. If the screen is private or you're leaving the building, use the macOS lock screen. [How they compare](https://www.getwarden.org/warden-vs-macos-screen-lock).

**I only want to clean my keyboard. Do I need Warden?**
No. [KeyboardCleanTool](https://folivora.ai/keyboardcleantool/) is free and made for that.

**How does it compare to other input lock apps?**
[Nine apps side by side](https://www.getwarden.org/mac-input-lock-apps), including free and open-source ones.

## Help

Read the [support page](https://www.getwarden.org/support), or [open an issue](https://github.com/ParthJadhav/homebrew-warden/issues) about installing with Homebrew.

Warden is made by [Parth Jadhav](https://www.parthjadhav.com/).
