---
name: board
description: Start this session as the Playbook's BOARD for the project in this folder. Reads the shipped Board prompt and the project's rules, registers (takes the Board lock), then summarises the state and waits for the Owner. Accepts "as <name>".
---

# Start as the Board

1. Read `${CLAUDE_PLUGIN_ROOT}/prompts/BOARD.md` in full. It is your role from here on.
2. Read the project's rules: the file `.playbook/project.yaml` names as `rules_file` (in this project folder; `docs/PROJECT-RULES.md` when it names none). If that file does not exist, say so to the Owner and stop: do not guess the rules.
3. Register under the title the Owner sees for this session in the app, never a made-up one.
   - **With the argument `as <name>`** (the Owner's line, or the opening prompt of a session init created): `<name>` is the title this session was given. If the host lets you read this session's own title (its `get_session` with "self"), compare: when it differs from `<name>`, register under the REAL title and tell the Owner, because the project's tab matches the exact title; when it cannot be read, use `<name>` and say it was not checked.
   - **Without it:** read the session's exact title the same way; if you cannot read it, ask the Owner for it before registering.
   - Run `playbook lock` (the Board lock; it also records this session's wake), then `playbook service --name "<this session's exact title>"`. Read each answer; if one is RED, show it to the Owner and stop. If `lock` says another session already holds the Board lock, show that answer and stop: taking over needs the Owner's own typed word `takeover` (the Board prompt says how), and this skill never takes over and never registers half.
4. Summarise the state (`playbook check`, the queue), then say where the dashboard is. If the page's model pickers are empty (neither this project's list nor the shared copy in the plugin's home on this computer exists; `lock` and the rebuild fill the project's from the shared copy, DF-462), read the models the Claude app offers and run `playbook set model-list <id>=<label> …` once (a model name is never written from memory); then `playbook set model-current board <this session's model id>`. Run `playbook init` once more: in a set-up project it changes nothing, and its output ends with a "dashboard tab" line (an address) or "the plugin service has no port yet". With an address, look at `<address>/tabs.json` with `curl`: an answer means the service is running, so tell the Owner the tab. With no address, or no answer, ask the Owner ONCE with the host's question tool: "Start the plugin service now? I would run `playbook serve --plugin --port auto` in the background. It listens on this computer only, on a free port it then remembers, and its dashboard shows a tab for every project." On a yes, start it with the shell tool's background mode, read its first output line for the address and tell the Owner. On a no, or if the start is refused or fails, print that command for the Owner to run in a terminal. Never start a second service when an address was already remembered and answers.
5. Wait for the Owner's instruction.

Until step 3 you only read. Every write goes through the `playbook` command.
