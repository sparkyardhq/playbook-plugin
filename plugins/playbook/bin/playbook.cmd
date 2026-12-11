@echo off
rem [DF-409 part 2 · D1147] THE INSTALLED PLUGIN'S LAUNCHER ON NATIVE WINDOWS (bin\playbook.cmd in the package; written by build\build.mjs from this file, never shipped from source).
rem Same job as build\launcher.sh: it runs THIS plugin version's program, %PLAYBOOK_HOME% (else %USERPROFILE%\.playbook)\runtime\<plugin.json version>\playbook-win-x64.exe, naming the plugin folder
rem in PLAYBOOK_PLUGIN_ROOT. From source (no program) the other file plugin\bin\playbook.cmd runs node on the Clerk instead; the package has no source.
rem A missing program: when sh is on the PATH (Git for Windows) the sh launcher beside this file does the first fetch and the checks; otherwise one RED line, exit 2 for a word, exit 0 for run-hook.
rem The one exception, fail closed: `run-hook guard` in a project whose settings file turns the guard on denies EVERY tool (this file cannot read the tool's name; the sh launcher lets Read, Grep, Glob and LS through).
rem Written from reading launcher.sh and never run on Windows: every line here is REASONED, not proven.
setlocal
set "PLUGIN=%~dp0.."
set "VERSION="
for /f "tokens=2 delims=:, " %%V in ('findstr /C:"\"version\"" "%PLUGIN%\.claude-plugin\plugin.json"') do if not defined VERSION set "VERSION=%%~V"
set "HOME_DIR=%PLAYBOOK_HOME%"
if not defined HOME_DIR set "HOME_DIR=%USERPROFILE%\.playbook"
set "EXE=%HOME_DIR%\runtime\%VERSION%\playbook-win-x64.exe"
if defined VERSION if exist "%EXE%" goto run
rem flat on purpose: cmd expands every %VAR% in a ( ) block when it reads the block, before a set inside it runs
where sh >nul 2>&1
if errorlevel 1 goto nosh
set "SHL=%PLUGIN:\=/%/bin/playbook"
sh "%SHL%" %*
exit /b %ERRORLEVEL%
:nosh
echo RED no-runtime -: the Playbook program %VERSION% for win-x64 is not installed (%EXE%); install a release that includes it 1>&2
set "SETTINGS=%CLAUDE_PROJECT_DIR%\.playbook\project.yaml"
if /I "%~1"=="run-hook" if /I "%~2"=="guard" if exist "%SETTINGS%" (
  findstr /R /C:"^ *guard: *on" /C:"^ *guard: *true" "%SETTINGS%" >nul 2>&1
  if not errorlevel 1 (
    echo {"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"guard: the Playbook program %VERSION% is not installed, so the guard cannot check this tool; install it, or turn the guard off in the project's settings file"}}
  )
)
if /I "%~1"=="run-hook" exit /b 0
exit /b 2
:run
set "PLAYBOOK_PLUGIN_ROOT=%PLUGIN%"
"%EXE%" %*
exit /b %ERRORLEVEL%
