# Adopting the Playbook on a project already under way

This guide is for a project that already has code, history and habits. It takes about an hour before set-up, and it saves days after it. Five steps, then a longer checklist from the first project that moved.

## 1. Is the project ready?

- **Git, one main branch, a clean tree.** Finish or park half-done work so `git status` is clean. Merge or note long-lived branches first: the Playbook works on one branch. Tag the last commit before set-up (for example `pre-playbook`).
- **A synced folder needs the sync setup.** iCloud Drive, Dropbox, OneDrive, Google Drive, Box or a NAS sync client can put a zeroed, older or deleted file back over a good one. Set-up and `check` recognise the named folders and, for a NAS client, a tracked file carrying the client's download mark, and show the sync setup card. The plugin watches every tracked file, holds builds, restarts and commits while one is wrong (Refuse, the default) or puts the committed copy back at once (Restore); choose in Settings › Sync, and keep a private git remote as the backup.
- **Your test command, run the gate's way.** The commit gate runs it on a fresh copy of the last commit, not in your folder. Run it once on a detached checkout or a clean clone. Tests that need data not in git should skip with a reason there and run in a separate script. Let every part run instead of stopping at the first failing `&&`.
- **What must never be touched.** Write down the ports of other programs, data folders, hosts and commands that stay yours (a deploy, a history rewrite). Protect data folders. Think twice before protecting your own app's port: a protected port also refuses your own checks of it.
- **Your rules and decisions, drafted first.** Put your existing rules in a rules file and your decisions in a decisions log before set-up, each with its date and in your own words. Set-up keeps them and only creates its own where none exist.
- **Back up what git does not hold:** databases with an integrity check, and any notes kept outside the project, stored outside the synced folder.

## 2. Choose your level

Each level adds to the one before. Move up only when the level below feels normal; you can move up at any time in Settings.

| Level | You get | You need |
|---|---|---|
| 0 · Records only | every request, decision and bug in one place; the dashboard | nothing more |
| 1 · Guard | protected ports, paths and commands are refused for every session | your protected list |
| 2 · Commit gate | no commit while the records are red or the tests failed | a test command you trust |
| 3 · Test rounds | numbered checks you run by hand | a way to see the running result |
| 4 · Releases | versions, a changelog, a package | a version and a changelog habit |

The first set-up card asks for your level and switches on what it needs. Level 3 needs nothing switched on, so the card offers 0, 1, 2 and 4. For a project already under way, level 1 is the usual start.

**Common cases:**

- **No tests at all.** Stay at level 1, and use test rounds as the main check. Add one smoke test (the program starts, the main page loads) and make it the test command before level 2. Never point the gate at a command that always passes: it would read as tested when it is not.
- **Slow or flaky tests.** Give the gate a fast, reliable subset. Run the long suite on a schedule or before a release, and file each flaky test as a defect instead of re-running until green.
- **No design step.** A bug is a defect and a small ask is a task. Use a design only where there is a real choice to make.
- **No releases.** Skip level 4; a commit on main is your unit.
- **Several people or branches.** Today the Playbook is one Owner, one Board session and one Developer session on one branch. Extra developer lanes exist but are off by default. Pick one person as the Owner for a trial.

## 3. Install and set up

1. Install the plugin once for your user, with the two lines in the README. It is then there in every folder.
2. Start Claude Code in the project folder. On a Mac, approve the Playbook program once when macOS asks.
3. Run `/playbook:init`. It writes its guesses and asks nothing in the session.
4. Open the dashboard and answer the set-up cards. Check each guess: the short name, the test command and the source paths can be wrong, and the protected lists start empty. Third-party code belongs in the protected paths, never in the source paths.

## 4. Bring the work in flight into records

| You have | It becomes |
|---|---|
| a goal or theme | an idea |
| a feature with open choices | a design, with a mockup and your questions as cards |
| agreed work, not started or half-done | a task; half-done work starts as building, with a note of what is done |
| a known bug | a defect |
| something to check by hand | a test round |

Start from what is open. Closed history stays in git.

## 5. The first week

**What only you do, and where:**

- Commit, by your word in the Board's session or the Commit switch.
- Edit the project's settings file: sessions may not; Settings and the set-up cards write it for you.
- Answer cards and waive a test round, on the dashboard.
- Type the words a card names, in the session it names: Your move holds everything that waits for you, typed words included, and no tap stands in for them.
- Release, install and publish, by their taps (each asks once).
- Turn autopilot and the hooks on, in Settings; after a pause, Turn on now or Keep it off on its card.
- Switch the Playbook off, remove it, or change its installed files: in your own Terminal; a session is refused. The guard alone can also be turned off by your tap in Settings. This closes the plain ways, not a command built to hide what it changes.

**What to expect:**

- Autopilot starts with the switches your level brings. Turn others on one at a time.
- A guard refusal never stops autopilot: the command never ran, so it only writes a red row. Three within 30 minutes pause autopilot, and it comes back by itself after 15 quiet minutes (or tap Turn on now on its card). Read the refusal and fix the command or the protected list.
- A stop you did not make yourself (a failed case, a red suite) comes back on by itself with your defaults after an hour; set that time in Settings, Autopilot, or tap Keep it off on the stop card. When nothing moves, the same Settings section says why.
- Once a day a stuck check finds items with no move for two days and no next step, and hands each to whoever moves it. Turn it off, change the days, or run it now in Settings, Autopilot; a run you start comes back as an answered item.
- The guard also refuses some plain-looking commands, such as a script that only names the settings file. Read the settings file with your editor or the dashboard instead.
- Commit early and often; uncommitted work is the only work at risk.
- After two weeks, compare your written rules with what the tool does, and fix the rules.

## Appendix: a worked checklist

The long form of step 1, from the first project that moved. Each step caught something real.

**Before anything**

1. Write the move down as a plan and get the Owner's approval, with a one-line undo for each step.
2. Re-check the plan against the exact release you will install, not the one you read about.

**Make the project ready**

3. Finish or park the work in flight, and leave a clean tree.
4. Back up outside any synced folder: the databases with an integrity check, an archive of `docs/` and `.claude/` with a checksum file, and any hand-kept notes. Then tag the last commit.
5. Run your test command on a detached copy of the last commit with no untracked data, and fix it until it is green there.
6. Test your protected list against the guard before choosing it. A protected port refuses any command that connects to it and any browser tab that opens it on your computer; a note or a search may name it. Make restarts a script with its own idle check, so the raw stop and start commands can be protected.
7. Move inline scripts out of pages under `docs/` into same-origin `.js` files: those pages run no inline script.
8. Move your own rules from a kept `mockup.css` to `mockup.local.css`, on colour tokens (`check` is red on a fixed colour), and delete the old file once: the next rebuild writes the plugin's own, and keeps it current. A rebuild also keeps `_template.html` current, unless it is your own copy. Keep it light-only if old pages carry their own light boxes.
9. Convert old mockups with a script you can run twice: a dry run on a throwaway copy first, whole numbers for decimal ones, `.revN` for copies, every link re-aimed before the rename.
10. Keep documents your app reads by name outside `docs/mockups/`; that folder holds only mockups.
11. Untrack `docs/mockups/index.html` and `all.html` if you track them: set-up writes them.
12. List the open work as a record tree: ideas for built areas, then their tasks. Import no closed history.
13. Write into your rules the settings that stay outside the plugin: app settings in a database, keychain item names (never their values), data folders, launch files and scheduled tasks.

**At install**

14. Before removing an older install, check its scope: `claude plugin list` shows the installs of every folder, not just this one.
15. Install, approve the program once, run `/playbook:init` and answer the set-up cards against your plan.

**After**

16. Plan the daily flow, a first-week review, and a check plus a whole test run after each plugin update. Keep the tag and the backups for 30 days as your way back.
