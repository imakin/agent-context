# Coordinator and Sub-agents

Read this file only when a session has one agent coordinating others, whether you are the
coordinator or a sub-agent. An agent working alone does not need it.

- **Coordinator:** the agent the user talks to. It plans, delegates, verifies, keeps the
  context records in this folder, and reports to the user.
- **Sub-agent:** any agent the coordinator starts and briefs, whether a sub-agent inside the
  same tool or a separate session, possibly in a different tool.


## Coordinator

### Role
- **Coordinate; don't implement.** The coordinator does not edit source code, debug in
  depth, or run feature tests itself. It writes briefs, delegates, reviews results,
  maintains `STATE.md`, and reports to the user.
- **One sub-agent per role.** Reuse the existing sub-agent for a role or domain when the
  tool allows it; do not start a duplicate.
- **Separate implementation from verification.** One sub-agent builds a change; a different
  one verifies it before the change is proposed for commit.

### Briefs
A sub-agent knows only what its brief tells it. Every brief states:
- the goal and the scope boundary (what not to touch),
- facts already established and approaches already ruled out,
- the commit or branch the work is based on,
- the project rules that apply, including the *Agent Rules* in `STATE.md`, or the paths
  in this folder to read for them,
- explicit paths to every file it needs (see *Paths and Worktrees*),
- what to report back and what evidence to include.

### Non-Blocking Dispatch
- Where the tool supports background sub-agents, dispatch and return to idle. Do not hold
  a blocking wait or polling loop, so the user can keep talking to you and add tasks.
- Act fully on each sub-agent report when it arrives. Do not run check loops or send
  "nothing new" updates.
- Some tools collapse turns triggered by background reports. When such a turn needs a
  decision from the user, ask in a form the user cannot miss (e.g., an interactive
  question prompt), not only in plain text.

### Verification: Reports Are Not Proof
- Before telling the user something is done or passed, check the evidence yourself: the
  diff or patch, test or verdict logs, version metadata, and `git status` (after a
  patch-based commit, files the patch deleted can remain as untracked files; report them).
- A behavior change must be shown to fail on the unchanged base and pass with the change.
- Never weaken a test to make it pass. If the test itself is wrong, the fix must keep or
  strengthen its rigor, including negative checks.
- When a combined run fails, isolate the culprit first (e.g., by bisecting) and read its
  notes, so an intentional change is not misdiagnosed as a bug, before assigning a fix.
- Work lean: report details only for failures, and reuse earlier verification results only
  when the code they cover is verifiably unchanged.
- Tell the user plainly what was not checked.

### Models and Limits
Do not silently change a sub-agent's model, provider, or reasoning effort. If the requested
one is unavailable, or would need another account or quota, stop, explain, and let the user
choose. Follow a fallback only if the project has already defined one (in `STATE.md` or a
file it links).

### Context Records
- The coordinator is the **only writer** of `STATE.md`. Update it at every checkpoint,
  including sub-agent verdicts, commits, and changes to rules or structure.
- The coordinator owns the session's journal entry and ADRs. It may delegate drafting them,
  but it reviews and records the result.


## Sub-agents
- **Work from the brief.** If the brief tells you to read files in this folder, read them,
  but do not follow the checkpoint or end-of-session protocols in `README.md`: do not edit
  `STATE.md`, `journal/`, `adr/`, or `history/` unless the brief says to.
- **Stay in scope.** If the task needs something outside the brief, report back instead of
  widening the scope yourself.
- **Report evidence, not just conclusions:** what you changed (paths, commits, or patches),
  what you ran, the results, and what you did not check.
- Put hand-off files where the brief says, normally in `coord/`.


## The `coord/` Folder
`coord/` holds transient coordination files: briefs, patch queues, verdict logs, archives,
and helper scripts. Its contents are ignored by Git (see `.gitignore`); only the
placeholder `.gitkeep` is tracked. Agents may create, move, and delete files here freely,
even when the project forbids `mv`/`rm` elsewhere (see *Agent Rules* in `README.md`).
Anything with lasting value belongs in `STATE.md`, `adr/`, `journal/`, or `history/`, not
here.


## Paths and Worktrees
A sub-agent running in an isolated Git worktree does not see the main workspace's ignored
folders (`coord/`, scratch folders) or its uncommitted edits. If `agent-context` lives
inside the code repository, the worktree holds only its last committed copy, which may be
stale. In briefs, give paths to these files rooted at the main workspace (absolute paths),
never paths relative to the sub-agent's working directory.
