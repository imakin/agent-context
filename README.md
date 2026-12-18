# agent-context - Context Entry Point

This folder is a mini-framework for persisting the working context of agentic AI within
a project so that it can be controlled, tracked with Git, and resumed by humans or other
agents without being vendor-locked to any specific AI brand or tool. Written on August 21, 2026 at https://github.com/imakin/agent-context

This folder is named `agent-context`. Throughout this document, filenames such as `STATE.md`
refer to files in this same directory. The `agent-context/...` path prefix is only used when the
working directory is the workspace root containing the `agent-context` folder.


## Instructions for Agents

> You are an AI agent working on this project. **Read this entire file before touching
> any code.** The documents in this folder serve as shared context across agents. Do not
> rely on internal tool memory as shared context; verify these notes against the code,
> Git history/status, configuration, and available test results.


## Instructions for Humans

Install this folder at your workspace root. Recommended layout example:

```
workspace/
├── agent-context
└── project-repo/
```

From the workspace root, run (Linux/macOS):

```
curl -fsSL https://raw.githubusercontent.com/imakin/agent-context/main/install.sh | bash
```

or on Windows (PowerShell):

```
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/imakin/agent-context/main/install.ps1)))
```

For the Indonesian version, end the command with `bash -s -- --lang id` or `-Lang id`. The
script clones this repository into `agent-context/` and renames its remote to
`original-repo`. Adjust the result by hand if your layout differs, e.g. remove
`agent-context/.git` when the folder should be tracked by a code repository instead.
Afterwards it offers to install itself as the command `agent-context-install.sh` (or
`agent-context-install.ps1`) in `~/.local/bin`, so the next workspace needs only that
command.

Then read `PROMPTS.md` and direct the agent to read this file. In the first session, the
agent will ask you to confirm the agent rules (see *Agent Rules*).


## Bootstrap and Workspace Layout

This framework can be used with a single repo, a monorepo, or multiple repos. If
`agent-context` resides inside a code repository, it is tracked by that repository. If
`agent-context` is a separate private context repository, place it as a sibling to the code
repository within the workspace. Choose your layout when starting, then document the
relevant repository locations in `STATE.md`.

If `agent-context` is intended as a standalone repository, the **human** must initialize the
repository (the install script's default clone does this) and configure its remotes during
bootstrap. Agents must not run `git init` or modify remote configurations; if the repository
does not exist yet, the agent must ask the user to set it up. Do not assume this folder is
already a repository just because it exists; agents can verify its status with
`git -C agent-context rev-parse --is-inside-work-tree`.

## Agent Rules

The *Agent Rules* section of `STATE.md` records rules the user has confirmed for this
project. Every agent follows them. The framework proposes two, both recommended "yes":

1. **Forbid `git push`?** Agents never push in any repository; the user pushes.
2. **Forbid `mv`/`rm` outside `coord/`?** Agents do not move or delete files (`mv`, `rm`,
   or equivalents such as `git mv`, `git rm`, `git clean`) anywhere in the workspace except
   `coord/`. Instead, they give the user verified, copy-paste-ready commands to run.

If a rule has no recorded answer yet (e.g., at bootstrap), ask the user to confirm it at the
start of the session, recommending "yes", and record the answer in `STATE.md`. Until the
user answers, follow the recommended choice. Later agents follow the recorded answers
without asking again. Other project-specific rules can be added to the same section.

## Reading Order

1. **`STATE.md`** - where we currently are, what work needs to be done, etc. **Mandatory, always.**
2. **Read on demand only**, do not read everything at once:
   - Files linked from `STATE.md` - read the ones relevant to the current task.
   - `adr/` - ADRs: technical decisions + their rationale. Read before changing
     anything fundamental (check first if a decision was already made).
   - `journal/` - previous session logs. Read the last 1-2 entries if `STATE.md`
     lacks sufficient context.
   - `history/` - superseded plans, designs, and explanations moved out of `STATE.md` or
     other files. **Normally not read**; open it only when the task truly needs to know
     how something used to be.
   - `COORDINATION.md` - rules for a coordinator and its sub-agents. Read it only when the
     session has one agent coordinating others.
   - `coord/` - transient coordination files (contents not tracked by Git). Read only the
     files your brief or task points to.
   - `PROMPTS.md` - **for users, not for you.** Agents do not need to read this.

## Keeping STATE.md Concise - MANDATORY

Every agent reads `STATE.md` in full at the start of every session, so every line in it is
paid for again in every future session. Keep it a short snapshot of *now*, not a history
and not a manual.

- **Keep only what the next agent needs to resume:** where things stand, what is in
  progress, blockers, dead ends not to retry, and next steps. One line per item where
  possible.
- **Link to details instead of writing them out.** Decisions and their rationale go in
  `adr/`, what happened during a session goes in `journal/`, and anything else worth
  keeping (setup notes, runbooks, findings, etc.) goes in its own file in this folder.
  `STATE.md` keeps a one-line summary plus the path, e.g.
  `Auth migration paused at step 3 - see journal/2026-08-21-1430-auth.md`.
- **Rewrite, don't append.** Each update replaces what is no longer true. Remove finished
  items; the journal records what was done.
- **Replace revised content; don't keep the obsolete version.** When a plan, design, or
  explanation in `STATE.md` is revised, replace the old text with a brief description of
  the current version. Do not keep the superseded text "for history". If that history is
  worth keeping, move it to `history/` and leave at most a one-line pointer. The same
  applies to any other living document in this folder.
- **`STATE.md` is the index, not the store.** In a large project this folder can hold many
  ADRs, journal entries, and other files; no agent reads them all. Agents read `STATE.md`,
  then open only the files relevant to the task at hand, so `STATE.md` must point to them.
  If a section keeps growing, move its details into another file and leave a one-line
  pointer.

## Cross-Repo Changes

If a task touches more than one repository:

1. Specify in `STATE.md` **before** starting which repositories will be modified.
2. Follow each repository's commit policies; create separate commits if that is the
   project's convention.
3. Record relevant commit hashes, uncommitted changes, and cross-repo dependencies in
   the journal or in `STATE.md`.
4. If cross-repo work stops before completion, clearly document the partially completed
   parts, the impact, and the recovery steps in `STATE.md`.

## Coordinator and Sub-agents

If one agent coordinates others, both sides follow `COORDINATION.md`. In short: the
coordinator is the only writer of `STATE.md` and the other context records. A sub-agent
working from a coordinator's brief does **not** follow the checkpoint and end-of-session
protocols below; it reports back to the coordinator instead.

## Checkpoint Protocol - MANDATORY

**Do not postpone recording context until the end of the session.** Sessions can end
abruptly due to tool limits, quota exhaustion, network issues, or user interruptions—not
because the work is finished. If you wait until the end, those notes will never be written.

**Update `STATE.md` whenever you reach a checkpoint**, rewriting it as a concise snapshot
(see above), which is when any of the following occurs:

- a meaningful step is completed (not after every single file edit),
- you discover something that changes the plan,
- you hit a dead end,
- you are about to begin the next long step.

Assume your session could terminate in the next second. The question is always: *if I stop
right now, can the next agent pick up where I left off?* If not, write it down first.

## End-of-Session Protocol - MANDATORY

1. **Update `STATE.md`** - status of each repo, what is partially done, and next steps.
   Remove finished items; record them in the journal entry instead.
2. **Add an entry in `journal/`** - a new file with a unique name, e.g.,
   `YYYY-MM-DD-HHMM-topic.md`. Append-only.
3. **Write an ADR in `adr/`** if there is a decision that is costly to reverse.
4. Commit context changes to the repository tracking `agent-context`, if project policy and agent
   permissions allow.

Ready-to-paste prompts to trigger this protocol can be found in `PROMPTS.md` (for humans).

## Status Honesty and Sensitive Data

Report things as they are. If a test fails, state that it failed. If something was skipped,
record that it was skipped along with the reason. Do not store tokens, passwords, private keys,
personal data, or other secrets in this folder. The next agent will take `STATE.md` literally—do
not provide overly optimistic reports.
