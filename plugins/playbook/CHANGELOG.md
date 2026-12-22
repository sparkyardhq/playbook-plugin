# Changelog

All notable changes to the Playbook plugin. The format follows Keep a Changelog; versions follow semantic versioning.

## [Unreleased]

## [0.2.6] - 2026-12-22

### Added

- Your messages from the Claude Duet main chat become request cards, tagged Duet (T-0249)
- A paired phone turns notifications on in its own Settings › Notifications (T-0240)
- Once a day, items that stopped moving are listed for whoever moves them next (T-0254)
- An A icon in the top bar and on each project card shows if autopilot is on (T-0255)
- All mockups share one look, kept current; your own style goes in mockup.local.css (T-0252)
- Your steps as tick boxes: ticks survive a reload, done waits for every box (T-0264)
- Plugin settings: a pairing QR popup, Forget all and the whole changelog (T-0265)

### Changed

- A note command built from a shell variable is refused, with how to write it (DF-445)
- The status bar shows how many changelog lines are missing, not the whole list (DF-447)
- A refused command no longer stops autopilot; three in 30 minutes pause it a while (T-0251, DF-460)
- The all-projects usage card fits the screen and never scrolls sideways (T-0253)

### Fixed

- The record check sums up old file headers in one line, not one per record (DF-440)
- Answering several set-up cards at once now turns on every hook you chose (DF-446)
- A bracket or special character in a command no longer breaks the guard (DF-442, DF-461)
- The page rebuilds less often, and a tap repeated within 10 seconds counts once (DF-450)
- Large projects: pages and rebuilds are faster, as unchanged records are reused (DF-449)
- Every request to you in the status bar must name its card, after a semicolon too (DF-444)
- A tap waits while the records are busy, instead of failing after 3 seconds (DF-451)
- Many open dashboard tabs no longer block each other from loading (DF-457)
- A mockup or all-projects page in a hidden tab rests, and catches up when shown (DF-457)
- Autopilot waits with a commit whose file is still in use by other work (DF-458)
- The "developer is idle" notice no longer counts paused work or running tests (DF-453)
- Set-up offers a missing standard step, also when your project has its own word (DF-459)
- A question card must show its options table; a mockup without one gets a warning (DF-441)
- Choosing the standard page on the set-up card now works, and drops an old copy (DF-443)
- The status bar folds its long parts behind more, on every screen width (DF-447)
- If the Board asks you something in its reply without a card, it must add the card (DF-444)
- The model pickers are no longer empty in a new project (DF-462)
- In a narrow window the tabs are one row, and links no longer land under them (DF-449)
- A dashboard in a hidden tab rests, and catches up when shown (DF-464)
- A test step's pass and fail menu also offers waive, with a box for the reason (DF-448)
- The Mockups tab also shows pages with no date in their file name (DF-452)
- The Board row counts the work in progress and lists it under show all (DF-463)
- A tap shows at once; one that was not saved is given back, and typing is kept (DF-450)
- Five wrong pairing codes cancel the code; only a tap makes a new one (DF-465)
- On the 1st, the chat still shows last month's lines, not an empty page (DF-465)
- A release is dated with your local day (DF-465)
- A device on a 100.x address is trusted only when it comes through Tailscale (DF-465)
- Two services pairing devices at once can no longer overwrite each other (DF-465)
- A request that is too large is cut off at once (DF-465)
- Pressing Wake the Board twice sends one wake (DF-465, DF-466)
- When a session waits for words only you may type, a card in Your move says so (DF-473)
- Settings says why the Board was not woken; a stopped autopilot restarts by itself (DF-474)
- Naming a protected port in a note or a search is allowed; connecting to it is not (DF-468)
- Save as defaults also remembers the Archive switch, and Use defaults restores it (DF-477)
- Naming a protected script or folder in a note or a search is allowed (DF-470)
- The queue's Open filter lists only work still to do; done work waits under Waiting to land (DF-475)
- A mockup you have seen changes only as a new revision, so you can compare (DF-476)
- The guard follows a folder change through a variable; if unsure, only reads pass (DF-469)
- A mockup page no longer shows a missing-file error for mockup.local.css (DF-484)
- The daily check for stopped work leaves out work that waits for a release (DF-478)
- A chat line or test evidence waits while the records are busy; it is not lost (DF-478)
- The A icon counts the switches that will come back after a pause (DF-478)
- A slow project keeps its own dashboard; the shared one no longer takes it over (DF-486)
- A file name that contains a protected word is no longer refused as the command (DF-471)
- A test step for you must give the full playbook path, so it runs in your Terminal (DF-472)
- If a check does not finish in time, the action is refused, not let through (DF-480)
- The page shows a tap's result in a few seconds, not after a 10-second wait (DF-482)
- Finished work closes by itself once its tests pass and nothing is left to build (DF-483)
- The guard also checks the folder a line stays in when a cd before it fails (DF-485)
- The guard reads a script handed to a shell, such as bash -c or eval (DF-487)
- related --run in a Developer's own copy tests that copy, not the main project's folder (DF-488)
- A step only you can do stays in Your move when its record is on hold (DF-481)
- a computer with no program no longer refuses every action; a broken guard names a way out (DF-492)
- audit findings 8 and 9: one way to read a time stamp, and eleven unused exports gone (DF-479)
- the mockup page test compares mockup numbers as numbers, so 100 and up sort right (DF-505)
- a Developer's test line naming two logs is no longer refused as not pasted (DF-489)
- With https on, the service no longer also answers on plain http (DF-181)
- Rounds held for a release are tested on the shared dashboard (DF-410)
- A page test waits for a redraw on its way before it taps (DF-434)
- The Claude Duet rule is in the prompts' source files too, so a release keeps it (DF-467)
- The guides, the README and the changelog say what this version does, in plain words (DF-491)
- The 0.2.5 part of this changelog is again exactly as it shipped (DF-507)
- The 0.2.6 public publish is no longer refused over the contact field's example address (DF-509)

## [0.2.5] - 2026-12-11

### Added

- A project's own plugin copy is named on the version chip and removable in one tap (DF-403)
- Rename a paired device on the Mac: a name of your own, shown on the device's own page (T-0242)
- A Waive button on a test round and on each check; a waive's reason is 3 to 200 characters (T-0243)
- Save this project's default autopilot switches; Use defaults turns that set on (DF-400)
- Every project's tracked files are watched for zeroed, returned or put-back copies (T-0231)
- A file a sync client put back wrong holds builds, restarts and commits until you decide (T-0232)
- A red sync banner with Restore, Keep and Remove it again on the project page (T-0232)
- Sync setup card in init, check and Settings, finding NAS sync clients by mark (T-0233)
- Board and Developer prompts carry three sync rules: no pausing, no retry, no .bak files (T-0234)
- Native Windows: playbook.cmd launcher, PATHEXT lookup, no jq/lsof/sh asked, test shell (DF-409)
- The built package ships bin/playbook.cmd, the Windows launcher for the win-x64 program (DF-409)
- A paired phone's Settings shows a read-only Open on my paired phone line (DF-412)
- Web push, the sender: encrypts and posts one message to a paired phone's push service. (T-0236)
- Web push, the store: each paired device's subscription; forgetting the device drops it. (T-0237)
- Web push, the routes: a paired phone subscribes and tests push; /sw.js shows notices. (T-0238)
- Web push, the events: paired phones are told of new cards, with quiet hours. (T-0239)
- playbook findings files a defect per numbered finding; check flags unfiled ones. (DF-431)
- playbook adopt-check <folder> reports what the Clerk would make of an older copy. (T-0244)
- playbook adopt-undo rolls an adoption back; the guard stays on and nothing is started. (T-0246)
- docs/adopting-an-own-copy.md: the steps to move an own copy onto the plugin. (T-0247)
- set-up card for an older own copy of the Playbook: A, B or C recorded, nothing changed (T-0245)

### Changed

- One range list of 13 in a drop-down on every page, three days by default (T-0229)
- The usage is a card above the projects: opens, Bars or Trend, axes (T-0230)
- push-line says COVERED when a phone's web push already tells the card. (T-0241)
- A test now pins that a project's tailnet-only reach holds on the shared service. (DF-428)

### Fixed

- Restart service on the plugin page checks its replacement on a cheap page, not /tabs.json (DF-402)
- The restart that installs that fix still fails once: stop and start the service by hand (DF-402)
- Other projects update from the public release; the shared service runs the user copy (DF-403)
- An answer or approve made from a mockup now marks that mockup seen (DF-405)
- The all-projects page no longer freezes the shared service while it reads figures (DF-404)
- On a phone the project name carries a small ▾ that opens the list ending in ⌂ All projects (DF-393)
- A project's Release check no longer counts the Playbook's own busy files as uncommitted (DF-396)
- A new project's model pickers fill from the models another project's Board already listed (DF-397)
- A project's login item finds the installed plugin at start, so an update needs no new unit (DF-398)
- On a phone the plugin page's Settings panel keeps inside the screen (DF-399)
- The top bar's Board and Developer pills stay through a failed read or record load (DF-401)
- A pairing page test waits for the page's first state read before checking (DF-406)
- A project page on the shared service shows the real port and the phone setting (DF-395)
- Two timing-shaped test cases no longer fail under load (DF-407)
- Four tests wait on a signal or a scaled bound, not a wall-clock guess (DF-408)
- Page, land-run and TLS tests wait on the store, toast or socket, not a short sleep (DF-408)
- Four service tests wait on a log line, a count or the page's own events, not a sleep (DF-408)
- Five page tests wait on the request, text or toast they need, not a 300 to 900 ms sleep (DF-408)
- Three page tests wait on the address, the frames or the search result, not a sleep (DF-408)
- Page tests wait on the store's writes, toast and painted frames, not fixed sleeps (set 6a) (DF-408)
- Page and service tests wait on the page's own signals, not 50-400 ms sleeps (set 6b) (DF-408)
- The usage card's Bars view draws its bars again (each day's stack had no height) (DF-411)
- Web push routes: the path list is exported, so the route table check passes. (DF-414)
- new skips a taken number instead of refusing, and queues counters.yaml first. (DF-416)
- A land run killed hard no longer blocks its commit: the mark names its pid. (DF-418)
- A broken pairing.json or inbox file is kept as .bad, never read as empty and overwritten. (DF-417)
- A plugin service started from a checkout restarts onto that checkout's code. (DF-413)
- The guard now sees wildcards, letter case, relative paths and runner prefixes. (DF-415)
- serve --plist for a project on the plugin service writes the plugin's login item. (DF-432)
- The plugin service's /events test waits for the stream, not 300 ms. (DF-408)
- The guard no longer reads words inside a git commit message as commands. (DF-427)
- A document's plain-text view now sends nosniff, so it can never run as a page. (DF-419)
- Wrong pairing tries after a code expires no longer make a new code appear. (DF-420)
- A forgotten phone's live updates stop within one keepalive tick. (DF-422)
- A service bound to one address now passes its restart: the check asks that address. (DF-421)
- Mockup pictures in subfolders of docs/mockups now show on a paired phone. (DF-433)
- Init's set-up cards are written under the Clerk lock, so they never race a Clerk word. (DF-425)
- Two related runs ending together no longer drop a kept summary line. (DF-426)
- The waits-on-its-mockup chat row is posted once even when two rebuilds run together. (DF-429)
- The usage panel re-reads only the history files that changed since its last refresh. (DF-423)
- A rebuild reads the archive once instead of twice. (DF-424)
- Phones paired with a project's own service now show on the plugin page to forget. (DF-430)
- The pairing page test waits out a redraw already on its way before it taps. (DF-434)
- adopt-undo checks everything first, removes its row last by path, refuses unknown flags (DF-435)
- adopt-check copies outside HOME, turns copy errors into RED, keeps --keep-copy copies (DF-436)
- findings: a Findings: heading, IDs at the end, titles never flags, waived kept (DF-437)
- plugin page: older pairing files kept safe (own service, git-tracked, names, chat row) (DF-438)
- Your move: a superseded or dropped design, or a closed task, no longer asks its questions (DF-439)

## [0.2.4] - 2026-12-06

### Added

- Adopting a project under way: a guide, /help, a level card and a synced-folder warning (T-0227)

### Changed

- The Playbook icon is the new Monogram: the app icons and the plugin pages' browser tab (T-0228)
- One copy each of the pid check, the runners' Clerk call and the typed-word check (DF-364)

### Fixed

- The Clerk lock's release removes only its own lock; dead-lock takeovers go one at a time (DF-356)
- A commit a hand-started whole run proved green is landed, not run again; waits are logged (DF-373)
- The version chip's install rows name the version being installed, not the running one (DF-367)
- The plugin's own project shows the plugin's last release and what landed since it (DF-371)
- Only the plugin's own project adds landed-since to its release data (DF-375)
- A test proves a release made by the Release run always goes public from that run (DF-372)
- A written word or tap stays written when its follow-up sweep fails; the answer says so (DF-357)
- A project with no service of its own records claude by itself; Install offers Find claude (DF-374)
- A word is matched however it is spaced, so a phone's two-space Mac-only word is refused (DF-359)
- The plugin service's pages refuse framing; an own-service tab opens its page instead (DF-358)
- The plugin service's mode sync runs one pass at a time; pages never wait behind a chain (DF-360)
- The standalone mockup server survives a bad address and answers only this Mac's names (DF-361)
- Pairing has one route; a busy lock never stalls pages; old idle phone tokens are pruned (DF-362)
- Two chat rows appended to one file in one write are both kept, a new month's too (DF-363)
- The owner-step card names the record by its title, not its slug (DF-377)
- A design's questions reach the Owner only once its numbered mockup is attached (DF-378)
- An owner step keeps the record's go beside it; owner-step refuses a step that is only a go (DF-376)
- The shipped Board prompt and its source match, and no changelog line looks cut (DF-386)
- A defect's questions and an unseen mockup reach the Owner before its go (DF-384)
- A paused record shows no question or mockup card (DF-385)
- A defect keeps its priority or plan card first; its question shows beside it (DF-387)
- Record text shows headings, bold, code and lists on the dashboard (DF-383)
- release-plugin typed in another project's chat is refused, not sent to its Board (DF-390)
- The first install is for every folder (user scope), so /playbook:init works in a new one (DF-388)
- A family the Mockups tab can't draw is named under its chips and by check (DF-391)
- A link inside a framed document updates the viewer's title and offers back to it (DF-389)
- An owner step's done tap says so in the chat and no longer waits for the Board (DF-379)
- A publish writes one chat row naming the range and the commits sent (DF-380)
- Landed and the green land run name the --close word; a committed task left building warns (DF-381)
- Autopilot's archive count, page-verdict line and Commit sentence no longer mislead (DF-382)
- The late-restore page tests hold the scroll until released, not behind a 1 s timer (DF-392)

## [0.2.3] - 2026-12-04

### Fixed

- A land run's rerun of only the failed files finds them on macOS (real-path filters) (DF-366)
- pluginRestart's answer check sends the page's own Origin and names a refusal's reason (DF-368)
- offmacPage's three hidden checks (both-off waits, no sideways scroll, no errors) run (DF-365)
- What's new on All projects shows headings and a list, not raw Markdown (DF-370)
- Only the Board's inbox listing is kept; a clear needs the lister's own listing (DF-354)
- The guard sees paths behind variables, record folders, the Clerk lock and git resets (DF-355)
- A record box's wake no longer files a second Owner note, so one line shows one count (DF-369)

## [0.2.2] - 2026-12-04

### Added

- A re-run of init offers the plugin's moves a project's moves table lacks, added on a tap (T-0223)
- new_priority: none starts new records with no priority until you set one (T-0224)
- A re-run of init finds your own prompts in a short list of places, not only docs/prompts (T-0225)
- A re-run of init lists your own skills that need a change and why, and rewrites none (T-0226)
- Claude usage across every project, and 1 year and All in every usage view (T-0211)
- A project's own family of pages is a chip on the Mockups tab, with each page's versions (T-0203)
- A project with its own service shows its icon on its tab and as the browser tab's icon (T-0204)
- A chat line the Board relays names its sender and has its own colour (T-0205)
- A message box on every open item: what you write there goes on that record as your note (T-0209)
- Settings › Your typed lines: choose where a line you type is filed (T-0212)

### Changed

- One Release tap runs the whole release and asks once before it goes public (DF-343)
- The Release card shows each step of the release, stops with one sentence, and asks once (DF-343)
- With new_priority: none, the "no priority yet" card is in Your move (T-0224)
- The all-projects page shows summary tiles and project cards; Settings is its own page (T-0211)
- Tests: psRace waits on the view-choice PUT's answers, not on sleeps (T-0207)
- The plugin service's JSON answers use the one shared helper (T-0213)

### Fixed

- Release and Publish on another project's tab refuse plainly, naming the plugin's tab (DF-342)
- A fix committed during a release goes into that release's changelog section (DF-345)
- The release's push no longer stops after going public for records finished meanwhile (DF-346)
- A release stopped by a real plugin folder no longer leaves a copy on every retry (DF-348)
- The release's last row says what it did on this Mac and how to run the new version (DF-344)
- An owner step's done tap on the dashboard works, for a step list or one sentence (DF-318)
- Settings › This project › Release opens (DF-349)
- A stopped release can be started over, so the next Release tap makes a new version (DF-347)
- A public install's Settings shows Install, which runs the public update (DF-350)
- A retried publish never reports published unless the version reached the public main (DF-351)
- The release build stops when its folders are not as committed, so only tested code ships (DF-352)
- After publish a Continue never rebuilds; the release waits for any running test run (DF-353)
- On a phone, a record opened from the Queue or the ring no longer sits behind the tabs (T-0209)

## [0.2.1] - 2026-12-03

### Added

- A new ledger word names a project's ledgers and its GitHub link (DF-303)
- Each project has its own release card; the plugin's card only on its own project (T-0183)
- A project's name opens a switcher of every project; no image shows its initials (T-0186)
- A project names a family of mockup pages in its settings, checked; the chip comes later (T-0203)
- A project sets its dashboard logo in its settings with the logo word; the page part waits (T-0204)
- chat --from <sender> files a relayed row with its sender; the page colour comes later (T-0205)
- POST /chat files a line as a note on any open record; the page box comes later (T-0209)
- The busy API takes 1y and all and a public install runs its update; the page comes later (T-0211)
- set owner-lines existing-first files a typed line on its open item; the Settings row waits (T-0212)
- The guard can now block named skills, their plugin's agents and listed tools in any role (T-0216)
- The plugin's own root now signs the Mac's certificate; tls root makes the iPhone profile (T-0214)
- The dashboard installs as one app with its own icon, window and an offline page (T-0215)
- A record committed without its changelog line is now refused at commit, in every project (DF-331)
- Protected ports can now be ranges (a-b), for apps whose dev server moves to the next port (T-0217)
- Writes to protected.gated files now wait until you type app closed for that record (T-0218)
- The guard now blocks direct writes to protected browser storage keys until you allow them (T-0219)
- chat.default_tone: info lets a Board chat row with no tone flag be a plain update (T-0220)
- The init skill offers to make the Board and Developer sessions, named from the short name (T-0222)

### Changed

- Every Board chat row takes a tone: ok, bad or info (DF-309)
- The Board and Developer prompts match the guard and the Clerk again (T-0201)
- The design and architecture documents match the code again (T-0202)
- Tests wait on the service's own signals and, so far, part of the page's (T-0206, T-0207, T-0208)
- Docs brought up to date since 0.2.0, and a code clean-up so far with no behaviour change (T-0210, T-0213)

### Fixed

- Switching panels keeps the Your move and Queue tabs' choice (DF-280)
- publish sends a project release's version tags with its commits, never forced (DF-298)
- A public install's update sheet names the public update command (DF-299)
- New projects start with only the settings the plugin reads, commits recorded (DF-300)
- The page's publish button sends the source to the private repository (DF-301)
- init guesses a Python test command and keeps third-party folders out of source (DF-302)
- A red whole run that names a missing file says it ran on a fresh copy (DF-304)
- A rebuild leaves mockup list pages a project keeps in git as they are (DF-305)
- The commit check's refusal says only your own terminal can skip it (DF-306)
- An .html page under docs/ is listed in Documents and opens drawn as a page (DF-307)
- The Tree's + new form can add a new epic (DF-308)
- Autopilot can approve a plan in a project whose decisions file has no D53 (DF-310)
- related --run runs node:test files with node --test beside the vitest files (DF-311)
- Start a fresh Board shows its steps even on a slow network (DF-312)
- init guesses a short name that reads like the project's own name (DF-313)
- A cd into .playbook passes the guard only when the rest of the line just reads (DF-314)
- Round cases nobody has judged are listed under autopilot as steps to judge (DF-315)
- Closing a service no longer waits on queued rebuilds; land runs retry failed files (DF-316)
- One malformed address no longer stops the shared plugin service (DF-317)
- The Clerk records an owner step's done for a list or a sentence; the page tap comes later (DF-318)
- An emptied state, lock or settings file is a RED, never read as the defaults (DF-319)
- The session-time cache keeps its last generation, and a damaged copy is kept aside (DF-320)
- A paired phone can no longer publish, release or turn a safety hook off (DF-321)
- A read word no longer overwrites a tap made while it ran (DF-322)
- validate no longer refuses a live request whose task was archived (DF-323)
- Record files are flushed to disk before they replace the old copy (DF-324)
- Chat rows are appended, and Clerk words read only the recent busy log (DF-325)
- A pairing code under a minute old is no longer replaced by wrong tries (DF-326)
- A land run runs the project's own test script when it does more than vitest (DF-327)
- An archive that stops part way no longer loses archived-defects rows (DF-328)
- A plus-new description that repeats a form flag word is refused with the reason (DF-329)
- A test of the example dashboard no longer fails when a test run crosses midnight (DF-332)
- Dashboard taps work on an installed plugin again: the page's inlined code no longer breaks (DF-333)
- Settings › Hooks lists every hook on an installed plugin, not only the sweep (DF-334)
- Each land run and release drives the built program's page and its first hour (DF-335, T-0221)
- A commit on a month's last evening now starts its land run (DF-336)
- The guard now refuses a direct Write or Edit of a Clerk-only file in every project (DF-337)
- An Owner word typed before any Board exists now says so instead of nothing (DF-338)
- The settings file init writes no longer has stray trailing spaces or space-only lines (DF-339)
- A project service's close no longer waits on a client that keeps a connection open (DF-340)
- Mockup pictures under docs/ (.png, .jpg, .gif, .webp, .svg) load on the dashboard (DF-341)

## [0.2.0] - 2026-11-26

### Added

- The package ships THIRD-PARTY-NOTICES for Node.js, yaml and qrcode-generator (T-0188)
- A failed test round has a Waive it card; the Owner's uat waive works on it (DF-290)
- Updates are checked against a signing key the plugin ships; the daily check is not on yet (T-0190, T-0199)
- An owner step can be a list of steps, each with its command (T-0194)
- The service warns when a tracked file turns to all zero bytes, naming who wrote it (DF-292)
- A new install downloads its program on first run, checked against the package's list (DF-293)

### Changed

- The Documents filters are one row of one-word tabs with counts, on desk and phone (T-0187)
- The licence: users own their work, Anthropic and updates stated, severability, a contact (T-0189)
- A question on a task past planned shows as its card in Needs you, now pinned (DF-282)
- Programs ship unsigned for now; the README says how to approve one on first run (T-0195)
- The clean-install check fetches the program as self-update does, signature first (T-0196)
- The licence is final: copyright SparkYard, US and Canadian law (T-0200)
- The shipped page has no Release, Publish or install tap of the plugin's own (T-0184)
- The page names its two publishes apart: publish source to the private repo, public release (T-0198)
- The README and the licence say only what this version does (DF-294)
- The first public release: installed from GitHub, the program fetched on first run (T-0193)

### Fixed

- A land run that fails or crashes posts a chat row and a service.log line (DF-279)
- The install refusal names playbook serve --plist, the word that records claude_path (DF-281)
- publish-plugin lets the commit attribution's noreply address through; others stay refused (DF-283)
- publish-plugin says why a program did not answer --version; the build leaves it executable (DF-284)
- A registry or watched-file change is noticed even when its file event is lost under load (DF-285)
- The service logs once when a tracked file goes missing from the checkout (DF-286)
- A rebuild names the watched files that caused it first, then the record changes (DF-287)
- Test runs no longer leave Chrome and run folders in the Mac's temp folder (DF-288, DF-289, T-0197)
- The archive never takes a failed test round; reopen --keep-state brings one back (DF-291)
- Finder's .DS_Store and similar files no longer ship in the package (DF-295)
- The shipped page no longer carries the hidden Install button of the plugin's own (DF-297)
- The Playbook's own project guards its build folder from Board edits (DF-296)

## [0.1.9] - 2026-11-22

### Added

- A DONE or PLAN note needs its short head; footer --chat posts the chat row with the footer (T-0170)
- A Settings row publishes the released version to GitHub, with its result in the chat (DF-241)
- Each project gets its own version, changelog and release-project word that tags a release (T-0182)
- The plugin dashboard has a ⚙︎ panel on the Mac for service, phone and plugin settings (T-0185)
- A project with no image shows a stand-in icon on the plugin dashboard's tabs (T-0186)
- The shared plugin service restarts by itself when its code changes, on the Owner's switch (DF-255)

### Changed

- The shipped plugin leaves out its own release, publish and install words and route (T-0184)

### Fixed

- The land run loads the Clerk lazily, which ends an import cycle through serve.mjs (DF-238)
- A take-over that binds removes its request; a start acts on requests only once it listens (DF-239)
- The install-route test stubs the restart, so no test leaves a real service running (DF-240)
- Publishing refuses unless the last green whole suite ran on HEAD itself (DF-242)
- Protected commands are judged per command word: rewrites are refused, quoted mentions pass (DF-245)
- The package ships the dashboard page minified, with no notes in its comments (DF-248)
- Release and publish refuse a suite run that exited 1 even when its json said success (DF-243)
- The publish word makes the first push to an empty origin, setting its upstream (DF-247)
- The guard refuses every protected command its text names again, and lets Clerk notes pass (DF-252)
- A second publish tap stays refused after the service restarts while a publish runs (DF-254)
- The publish word matches origin's main by its exact name and refuses an uncounted push (DF-253)
- The release line says a whole suite is running instead of finding no result (DF-250)
- The release card lists a record its commit names first, even with no recorded commit (DF-251)
- A shell command can no longer change project.yaml; only the Clerk writes it (DF-244)
- The guard reads git's own subcommand, and refuses skipping the pre-commit hook (DF-246)
- A shell command can no longer change any Clerk-only record file, not only project.yaml (DF-249)
- The plugin dashboard's ⚙︎ panel can restart the shared service and open it to your phone (DF-255)
- A test keeps the restart's publish window equal to the publish word's own (DF-256)
- The plugin's own service.yaml keeps its header and gets no project settings (DF-257)
- The shared service starts on its own saved port even when a project protects it (DF-258)
- A land run's Suite rows and Commit hold wait for a busy Clerk lock and log when lost (DF-259)
- The publish word stops a network step that hangs past 2 minutes, so the Clerk lock frees (DF-260)
- Docs and mockup pages get a script policy and nosniff; their own scripts no longer run (DF-261)
- The Mac's pairing and settings routes answer only the dashboard's own page (DF-262)
- The chat month file is parsed once per change, not at every read (DF-270)
- A new phone can pair through the shared service: it opens the pairing door, as a project's (DF-263)
- The shared service's events stream sends a keep-alive every 25 seconds (DF-273)
- A release that failed after its commit is finished by the next tap, not raised again (DF-266)
- Only one plugin install runs at a time across every project on the shared service (DF-271)
- A session stamp is written by rename, so two hooks at once no longer lose its fields (DF-274)
- The busy log's first write of a month no longer truncates another process's row (DF-275)
- Every project registry write takes the plugin home's lock, so none drops a new project (DF-276)
- Publish judges the archive with the commit sweep's own check and its Commit exception (DF-265)
- A lane's writing git on the main checkout is refused, whatever branch it names (DF-267)
- The guard keeps a session's own role when it changes folder outside its project (DF-268)
- Write and Edit refuse Clerk-only files in a lane worktree too (DF-269)
- A refused inbox clear keeps its evidence: folders go only when the clear commits (DF-264)
- The shared service logs a request error and answers 500, not a silent 400 (DF-272)
- The release accepts records-only commits after the last green whole suite (DF-277)
- playbook suite with a flag prints its usage instead of starting a whole suite (DF-278)

## [0.1.8] - 2026-11-20

### Added

- The Board can mark a chat row with --tone ok or bad, for the page to show in colour (T-0179)
- Land-run rows and the Board's landing reports show green, red or amber in the chat (T-0179)
- The Mockups tab shows the project's own chips, from project.yaml's mockups groups (T-0164)
- Settings › Autopilot shows the archive switch in its own row, with its hold when held (T-0180)
- A paired phone can save itself on the Mac's other addresses from Settings (T-0181)

### Changed

- The Settings button shows the standard cog instead of the eight-spoke icon (T-0171)

### Fixed

- A template save the watcher hears without the file's name still rebuilds the page (DF-230)
- After a release the release card counts from the released version, not the running copy (DF-231)
- A restart loads this project's currently installed plugin copy, not the old running one (DF-232)
- The version chip and Settings offer the install when a newer release is in the marketplace (DF-231)
- A long tree title ends in an ellipsis, so the row's percentage stays in view (DF-217)
- An idea with the Owner's go gets the Board's design card, and its tree row the go button (DF-214)
- A hand-started serve --take-over is handed the port, and one that cannot take it exits (DF-236)
- The watch tests wait for the rebuild with a load-scaled bound (DF-233) (DF-233)
- settingsBlock's every-switch-off check runs again (DF-234) (DF-234)
- The autopilot page tests read the eight switches by their key (DF-235) (DF-235)
- The take-over give-up test waits for its closed watches to be released before counting (DF-237)

## [0.1.7] - 2026-11-19

### Added

- Publish checks refuse a release with a red suite, a secret or an unsigned program (T-0147)
- reopen brings back an archived record of any kind under its own number (T-0175)
- An archive switch moves records closed 3 days after a green land run, in its own commit (T-0176)
- Land runs skip records-only commits, wait at most 15 min for load, and run at low priority (T-0178)
- A paired phone can save itself on the Mac's other names with a 2-minute, one-use link (T-0177)
- The Owner-only publish-plugin word pushes the package and makes the GitHub Release (T-0147)
- The check warns when a mockup page dated on or after the init day keeps mockup-legacy (T-0173)
- Each release also publishes the public repository's README and marketplace file (T-0148)
- A clean-computer install check runs the package from nothing before a publish (T-0149)

### Changed

- This project runs the installed plugin: bin/playbook is gone and playbook is on the PATH. (T-0109)
- The owner-dashboard launcher starts the plugin service on port 47100 (T-0174)

### Fixed

- The graph hint now reaches sessions that search through Bash, at the session start (DF-222)
- A land run waiting for load now counts as running, so a second one never starts beside it (DF-221)
- The service log names each pairing and each device's first HTTPS visit, never a token (DF-224)
- Init no longer fails on a fresh install of the compiled program (the yaml need is met) (DF-225)
- A restart of the Board's session keeps the Board lock, so autopilot no longer stops (DF-226)
- A page request failing after its answer started no longer stops the dashboard service (DF-227)
- The Board prompt's automatic-archive paragraph survives the release's prompt refresh (DF-228)
- The ready-to-commit count no longer includes a task already committed but not yet landed (DF-229)

## [0.1.6] - 2026-11-17

### Added

- The plugin builds into one program that needs no Node; Apple-silicon Macs only so far (T-0144)
- The Board closes a request as soon as it files the record the request became. (T-0156)
- An opened card or row shows its whole title first when the header cut it. (T-0158)
- Record numbers link to their record, and the Tree can show archived records read-only. (T-0142)
- Settings shows who is registered, who holds the Board lock and each role's start line. (T-0137)
- The build makes the program for Intel Mac, Linux and Windows from checked Node downloads. (T-0144)
- The architecture is documented: storage, data flow and the layers (docs, mockup 40). (T-0160)
- A migration guide says how a project already in flight moves onto the plugin. (T-0161)
- The Board's turn is logged at its prompt with what started it (Owner, Dev, a wake, other) (T-0168)
- The suite's done row counts Python unittest and node --test runs (exit code decides) (T-0165)
- project.yaml mockups.groups adds named chips to the mockup list page (part A) (T-0164)
- related --run keeps its last 20 summary lines; a reader for DONE and PLAN heads (part A) (T-0170)
- The land-run decision: start, record-only landing, Dev's wake (part A) (T-0169)
- A mockup-legacy tag lets a pre-plugin page skip the colour and status rules (T-0163)
- Self-update: a daily check fetches and verifies a new version; a notice says what to run (T-0146)
- The service starts each commit's land run, lands its records and wakes Dev. (T-0169)

### Changed

- A release refuses while a landed record has no changelog line, naming each one. (DF-200)
- A defect's question is answered on its card like a design's; the answer never moves it. (T-0159)
- The guard answers each tool call faster: it no longer reads every record's notes. (DF-206)
- playbook related --run also runs the tests that drive a Clerk word the change touches. (DF-210)
- The chat loads its last 200 lines, and adding a line no longer rewrites the whole month. (DF-207)
- The hook tests run the plugin's live hook entry, its switches included. (DF-208)
- Your move shows only what waits on you; the Board's and developers' work is in the Queue. (DF-199)
- Mockups and Documents share one layout that fits the window, with search, sort, filters. (T-0139)
- The dashboard loads half the data; older notes load on open and search still finds them. (DF-211)
- The dashboard service compresses the page and its data: about a quarter of the bytes. (DF-213)
- The Board's prompt says a defect may carry questions answered on its card. (T-0157)
- DF-214 step 1: a go on an idea is recorded, state kept, with undo (DF-214)
- Mockup numbers run 2 to 4 digits; lists sort them as numbers (99 before 100) (T-0162)
- The service no longer wakes the Board for its own held items (T-0166)
- End-of-turn check: the service's own page rebuild counts; waits up to 5 s for it (T-0167)

### Fixed

- A dashboard chat line that names a record goes on that record, as in the session (DF-196)
- Two writers at once no longer erase each other's chat row, state or settings change (DF-203)
- The compiled launcher blocks edits when its program is missing and the guard is on. (DF-201)
- The shipped Board prompt matches the current rules and names no single computer. (DF-202)
- playbook related --run is green only when vitest succeeded and no test was skipped. (DF-204)
- A failed release leaves no files changed, and says first when its commit would be refused. (DF-205)
- A broken or missing project.yaml no longer turns the guard off or blocks its repair. (DF-208)
- An empty lock no longer blocks every write; a failed restart keeps the network setting. (DF-209)
- A set-up choice that cannot apply here shows disabled with its reason, not as a tap. (DF-191)
- Every Tree row shows its own progress; unstarted ideas, designs and plans count as 0%. (DF-198)
- Converting the archive refuses while the installed plugin is too old to read folders. (DF-197)
- The page no longer saves your view on every redraw; only your own choices are sent. (DF-193)
- A page that must reload never drops your typing: if saving it fails, it waits and retries. (DF-192)
- The plugin's own tests no longer leak a saved view choice into the next test. (DF-212)
- A commit made while the dashboard rebuilds no longer fails on git's index lock. (DF-215)
- The plugin's dashboard no longer takes over a project whose own service answers late. (DF-216)
- A typed chat line survives the page's forced reload when a redraw lands mid-reload (DF-218)
- The service lands a commit titled 'T-n part B:' or naming a second record after ';'. (DF-219)
- The Board's model pick no longer stays 'sent' after a hand switch or an unrecorded apply. (DF-220)

## [0.1.5] - 2026-11-15

### Changed

- The code no longer assumes one Mac's paths, ports or tools; Linux and Windows untested (T-0145)
- The code finds its own files through one root, ready for the compiled build (T-0144)
- playbook related runs every named test file in one call, with the land run's worker rule (T-0151)
- The service's routes live one area per file (T-0153)
- The page's parts become modules checked without a browser, the Queue filter first (T-0154)
- The Tree's header is one line, with help at the right end (T-0141)
- An archived record keeps its own folder; a one-time convert moves old month files (T-0142)
- The plugin's own tests share one example project per run and decide the guard in-process (T-0152, T-0155)

### Fixed

- An autopilot switch tap no longer shows pending after the service has applied it (DF-190)
- Init names the settings it adds to project.yaml instead of printing [object Object] (DF-189)
- The plugin's own tests no longer go red on a busy Mac (DF-194, DF-195)

## [0.1.4] - 2026-11-15

### Added

- Release notes in the changelog format, folding by version and section (T-0140)
- A Queue filter: open, held, closed and all, for every kind (T-0138)
- The version chip installs a newer release into Claude Code from the Mac (T-0143)

### Fixed

- A held commit's refusal says why and how to grant the fix (DF-184)
- A typed message about a record goes on that record (DF-185)
- Init and the hooks no longer mistake the plugin's home folder for a project (DF-188)
- After a release the page and the release line say to update the installed copy (DF-180)
- playbook related names the few whole-file checks a change must run, not most of the suite (DF-164)
- A page rebuild makes far fewer git calls for the Shipped tab's dates and sizes (DF-173)
- A release is no longer blocked by a test that is skipped in every normal run by design (DF-179)
- The plugin's own tests are faster, steadier under load and clean up their temp folders (DF-174, DF-175, DF-176, DF-177, DF-178, DF-182, DF-183, DF-186, DF-187)

## [0.1.3] - 2026-11-14

### Added

- Permission modes per role and the shipped allow-list (T-0027)
- A re-audit of every design against what is built, once all open work is done (T-0061)
- A clean break: a button that starts a fresh Board session (T-0081)
- A sweep refusal shows as a red row on the commit card (T-0115)
- The busy strip: two thin lines under the top bar; a tap opens the chart (T-0134)
- Settings redesigned: a grouped sidebar, one-line switches, folding details and search (T-0136)

### Fixed

- The commit card no longer offers a commit the pre-commit check would refuse (DF-136)
- The Board wake no longer repeats the same lines after every service restart (DF-139)
- The dashboard page shows the plugin's real version, updated by each release (DF-141)
- The installed playbook command works through the marketplace's link (DF-142)
- Ad hoc filing no longer takes the service's own wake lines for the Owner's (DF-143)
- A design or plan moves to done once its last task closes (DF-144)
- Mockup page headers no longer go stale (DF-145)
- Mockup pages and their revisions no longer have to be made by hand (DF-146)
- The plugin service's tab strip has its missing controls; a failed rebuild is logged (DF-147)
- Busy totals are worked out on the Mac; documents are served as Markdown by id (DF-148)
- The busy strip no longer shifts the page when it fills in (DF-149)
- Closing two items in one sweep no longer loses a chat row (DF-150)
- Each busy-strip line opens its own chart; a second tap closes it (DF-151)
- The busy strip sits just below the title row's buttons (DF-152)
- Commits made under the Commit switch show as autopilot steps (DF-154)
- The settings switch knob follows the light and dark themes (DF-155)
- A defect that shares its parent task's file can commit its own fix (DF-157, DF-171)
- The guard no longer takes a commit command inside quoted text for a real one (DF-158)
- A superseded test round no longer asks to be placed in the tree (DF-159)
- The Clerk refuses a flag it does not know, naming it (DF-160)
- A refused commit holds only the Commit switch, not all of autopilot (DF-161)
- A new set-up card goes last, so earlier questions keep their numbers (DF-162)
- Autopilot no longer asks to commit a record that is already committed (DF-163)
- The clean-break control no longer wraps the desk top bar onto a second row (DF-170)
- A hidden Settings row no longer counts as a model row (DF-172)
- The plugin's own tests are steadier under load and no longer go stale at a release (DF-123, DF-137, DF-138, DF-140, DF-153, DF-156, DF-165, DF-166, DF-167, DF-168, DF-169)

## [0.1.2] - 2026-11-13

### Added

- One hooks file in the plugin with a switch per hook (T-0023)
- Guard refusals reach the Owner as chat rows (T-0024)
- A settings change asks keep or undo (T-0025)
- PreCompact blocks once and the briefing and compaction steps (T-0026)
- The three rule layers in place (T-0028)
- Init checks what the Playbook needs (T-0054)
- Init writes the project skeleton, never overwriting (T-0055)
- Init registers the project and adds its dashboard tab (T-0056)
- Init writes the set-up cards (T-0057)
- The init word and the playbook:init skill (T-0058)
- The two Off the Mac switches in Settings (T-0064)
- One push line per new card from the Board's turn (T-0065)
- The end-of-turn hook reminds the Board of an unsent push (T-0066)
- The claude.ai status copy, status only (T-0067)
- Each session applies the other's model pick (T-0093)
- approve <n> --go: the Owner's go is the approval, one Board step after the plan audit (T-0096)
- landed closes a task whose round passed and fixes a defect with proof (T-0097)
- The Clerk refuses a questions.yaml on an ad hoc item (T-0098)
- An optional git pre-commit check that runs the sweep checks (T-0099)
- A defect names the project that reported it and its plugin version (T-0100)
- playbook report-defect sends a defect to the plugin's maintainers from any project (T-0101)
- The guard refuses writes to the plugin's installed folder in every project (T-0102)
- The release card and a changelog line (T-0103)
- Settings › Plugin: version, changelog, reported defects, a chip when out of date (T-0104)
- Records name the requirements they cover (T-0105)
- The carry-over checklist, computed from the records (T-0106)
- The carry-over checklist page in Documents (T-0107)
- The Board fills in what each record covers, and the plan and audit rule is written down (T-0108)
- Settings › Hooks: one row per hook; a switch opens its card (T-0112)
- The no-owner-instance hook: no browser tool on a protected local port, on by default (T-0113)
- The graphify-first hook: suggests graphify before a search, never blocks (T-0114)
- Init run again turns every difference into a card (T-0116)
- The registry row stays current on a re-run; a moved project gets a new row (T-0117)
- Init's Start the Board card and its chat row (T-0118)
- Init's Off the Mac card: offers the push and the status copy, both off (T-0119)
- A versioned API: apiVersion, DATA.schema, docs/API.md, SSE ids and since (T-0120)
- Every tap's word comes from the Mac, with confirm and undo (T-0121)
- Sign-in with a device token, paired once per Mac at the plugin service (T-0122)
- The private network's name is accepted; off the Mac only over it or HTTPS (T-0123)
- HTTPS on the home network with a pinned certificate, and a CSP on the page (T-0124)
- Fallbacks for Mac-only actions: the wake POST, /lane returning its text (T-0125)
- Lists and labels are worked out on the Mac, not in the page (T-0126)
- View choices kept per device on the Mac, browser memory as the fallback (T-0127)
- Work held on an Owner card past a set time is set aside so the next task can start (T-0128)
- The progress popup opens each epic to every level under it, counted on the Mac (T-0129)
- A red land run stops only the Commit switch, after one rerun at low load (T-0130)
- Use defaults turns on exactly five autopilot switches (T-0131)
- Settings › Hooks: each hook's plain-words description as a tooltip on its switch (T-0132)
- The dashboard marks a Developer idle with work in building by itself (T-0133)

### Fixed

- The plugin dashboard's project tab shows the project's icon (DF-070)
- The plugin dashboard's project tab shows a progress ring (DF-071)
- A phone's home-screen shortcut has the project's icon (DF-072)
- A paired phone can open evidence files and logs (DF-073)
- A refused tap or Clerk word reaches the chat, not only a toast or the terminal (DF-075)
- The graph view pinch-zooms on a phone, and finished branches fold (DF-077)
- A model row no longer stays pending after the Board has recorded the model (DF-091)
- A held record with an open Owner question still shows its question card (DF-098)
- Start next is no longer kept idle by stale records left in building (DF-099)
- Start next skips a task that still waits on others (DF-100)
- A phone can pair by scanning: the address offered works on Android too (DF-101)
- A view choice made just before a reload is kept (DF-103)
- A land run's rerun keeps the first run's log and result (DF-106)
- The pre-commit check no longer refuses every Board commit while an archive waits (DF-107)
- The busy panel's waiting band ends after a land run's rerun (DF-109)
- A held Commit can come back after its fix is committed (DF-110)
- With the phone switch off, the Focus row says off (DF-112)
- The rollback check lets a deliberate undo through (DF-113)
- playbook related finds tests that read a changed file by path or reach it through imports (DF-114, DF-116, DF-118)
- A dashboard chat line that already became an ad hoc item is not filed twice (DF-115)
- A task left in building with no work no longer stalls the queue unseen (DF-117)
- chat_months in project.yaml is read (DF-119)
- lane_ports in project.yaml has a reader (DF-120)
- Leftover test helpers are removed from the dashboard (DF-121)
- The Board is woken when the Developer goes idle with work in building (DF-122)
- An autopilot wake says when Owner rows wait in the inbox (DF-124)
- The Board is woken when approved tasks have no plan and the Developer holds nothing (DF-125)
- An autopilot hold no longer removes the Board's only wake (DF-126)
- state.yaml's defaults declare every key the plugin reads (DF-127)
- Init's needs check warns about a missing browser or Claude Code desktop (DF-128)
- The design document says which earlier chapters were carried or dropped (DF-131)
- A defect closed as wontfix no longer turns the records red (DF-133)
- The wake lock clears when a Board turn ends without a chat row or footer (DF-134)
- The plugin's own tests are steadier under load and never see a live session (DF-097, DF-102, DF-104, DF-108, DF-111, DF-135)
