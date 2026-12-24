# Playbook for Claude Code

Playbook gives a software project a working structure inside Claude Code: a **Board** session that plans, reviews and decides, **developer** sessions that build, a **Clerk** that keeps every idea, design, task, defect and test round as a record, and a **local dashboard** in your browser that shows what is happening and what is waiting for you.

> **This repository holds only the released plugin.** It contains no source code: each version is published here as a ready-to-install package, with one compiled program per platform. Like any program on your computer, a compiled program can still be taken apart by a determined expert; the licence covers the rest.

## Requirements

- [Claude Code](https://claude.com/claude-code)
- git, with your name and email set (`git config --global user.name` and `user.email`)
- macOS (Apple silicon or Intel), Linux (x86-64), or Windows (x86-64, preview)

## Install

Once, on your computer:

```bash
claude plugin marketplace add sparkyardhq/playbook-plugin
claude plugin install playbook@playbook-plugin
```

Moving a project that is already under way? Read [ADOPTING.md](ADOPTING.md) first: what to get ready, which level to start at, and the first week.

Then, in each project you want to run with Playbook, start Claude Code and run:

```
/playbook:init
```

When set-up is done, in the Claude desktop app, the init skill offers to create the project's Board and Developer sessions for you, named from the project's short name (for example `GD-Board` and `GD-Dev`). Say yes and each opens with its own skill and registers itself; there is nothing to type. Where Claude Code can't open sessions (a terminal), init prints two start lines instead. To start the Board session yourself:

```
/playbook:board as GD-Board
```

And in a second session, to start a developer:

```
/playbook:developer as GD-Dev
```

(`as <name>` is optional. Without it, the skill registers under the session's own title.)

## First run: approve the program once

The programs are not signed yet, so macOS and Windows ask you to approve each version's program once, the first time it runs:

- **macOS:** the first run is blocked with a message that Apple cannot check the program for malicious software. Open **System Settings › Privacy & Security**, find the line naming `playbook-darwin-…`, choose **Open Anyway**, then confirm with your password or Touch ID.
- **Windows:** SmartScreen shows "Windows protected your PC". Choose **More info**, then **Run anyway**.
- **Linux:** nothing to approve.

## Updates

Once a day at most, when a Claude Code session starts, Playbook asks this repository for the latest release. It fetches the newer program, checks its checksum and signature, and tells you in one line. Update with the line below, or with the Install button in the dashboard's Settings. "Check for updates" in the plugin settings panel asks now. Set `PLAYBOOK_UPDATE=off` to stop the fetch; you still get the one-line notice.

At any time, update by hand:

```bash
claude plugin update playbook@playbook-plugin
```

After the update, start a new Claude Code session. The dashboard restarts on the new version by itself, within about a minute.

## If every action is refused

Playbook checks each action before it runs. If the check itself is broken, every action is refused, reads too, with a line that starts "⛔ guard:". Your sessions can't repair that, so you do it, in your own terminal:

```bash
claude plugin disable playbook@playbook-plugin --scope user
```

Then restart your Claude Code sessions. Your records stay as they are, but Playbook checks nothing until you switch it on again: update it first (see Updates), then run the same line with `enable` in place of `disable`.

If the line says "not checked in time", your computer was busy: wait two minutes and try again first.

## One dashboard, and your phone

One dashboard serves every project on your computer, one tab each. Pair a phone from it with a code to read and answer from your own network (your home network or your tailnet), over HTTPS, with notifications.

## What it sends

Playbook itself sends nothing about your project from your computer unless you turn on something that does: phone notifications (the project's name, a record's number and a short line, encrypted for your phone), the claude.ai status copy, or publishing. Your Claude sessions talk to Anthropic as they always do. The first time Playbook runs, it downloads its program for your platform from this repository's Releases, once, and checks it against the checksum list that comes with the plugin. It also asks this repository, once a day, which version is the latest. Those requests carry no project, name or file.

## Changes

Each version's changes are in [plugins/playbook/CHANGELOG.md](plugins/playbook/CHANGELOG.md), and on its page under Releases.

## Licence

Playbook is free to install and use, but it is not open source. See [LICENSE](LICENSE).
