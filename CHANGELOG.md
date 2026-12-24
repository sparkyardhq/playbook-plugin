# Changelog

What is new in each version of the Playbook, in plain words. Changes before 0.3.0 are on each version's page under Releases.

## [0.3.0] - 2026-12-24

### Added

- Early preview: a Codex session can work as the Developer. It runs only in a made-up practice project for now, not in your real ones.
- You can set your project's current version number yourself.
- Mockup pages can be renamed or renumbered, and everything that points to them follows.

### Changed

- You decide when your taps and notes go to the Board: they wait until you press "wake the Board".
- The Playbook does less work in the background, so it needs less of your computer.
- Short test runs can start while the computer is fairly busy, so they wait less often.
- The project page uses your device's own fonts and no longer loads any from Google.
- When something waits for words that you must type, the page says so more clearly.

### Fixed

- Security: a session cannot turn off the Playbook's protection. Only you can.
- Security: a session cannot give your approvals or test results for you.
- Security: only the Playbook's own page can send changes to the dashboard, and more ways around the protection are closed.
- After an update, each dashboard restarts on the new version by itself.
- A tap made while the Playbook is busy is kept, and the button shows it at once.
- Your answers are saved in full when one answer settles two things.
- The Board's summary on the dashboard is the same as the one in its replies.
- A request with steps for you now has one button to say that you are done.
- Documents open in the Documents tab, not in a new window.
- Queue rows always show their number and name, on a phone too.
- The usage page counts every month of every project.
- The Sync setting shows which choice is active.
- A phone notice that could not be sent is tried again.
- Setting up a project inside an existing Git repository no longer makes a second one.
- Autopilot stays off when you turn it off during a pause, and offers only steps that can really be done.
- A stopped or interrupted release no longer blocks the next one.
