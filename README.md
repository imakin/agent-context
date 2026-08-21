# AGENT - Context Entry Point

This folder is a mini-framework for persisting the working context of agentic AI within
a project so that it can be controlled, tracked with Git, and resumed by humans or other
agents without being vendor-locked to any specific AI brand or tool. Written on August 21, 2026 at https://github.com/imakin/agent-context

This folder is named `AGENT`. Throughout this document, filenames such as `STATE.md`
refer to files in this same directory. The `AGENT/...` path prefix is only used when the
working directory is the workspace root containing the `AGENT/` folder.


## Instructions for Agents

> You are an AI agent working on this project. **Read this entire file before touching
> any code.** The documents in this folder serve as shared context across agents. Do not
> rely on internal tool memory as shared context; verify these notes against the code,
> Git history/status, configuration, and available test results.


## Instructions for Humans

Copy the entire `AGENT/` folder to your workspace root. Recommended layout example:

```
workspace/
├── AGENT/
└── project-repo/
```

Then read `PROMPTS.md` and direct the agent to read this file.


## Bootstrap and Workspace Layout

This framework can be used with a single repo, a monorepo, or multiple repos. If
`AGENT/` resides inside a code repository, it is tracked by that repository. If
`AGENT/` is a separate private context repository, place it as a sibling to the code
repository within the workspace. Choose your layout when starting, then document the
relevant repository locations in `STATE.md`.

If `AGENT/` is intended as a standalone repository, the **human** must initialize the
repository and configure its remotes during bootstrap. Agents must not run `git init`
or modify remote configurations; if the repository does not exist yet, the agent must
ask the user to set it up. Do not assume this folder is already a repository just
because it exists; agents can verify its status with
`git -C AGENT rev-parse --is-inside-work-tree`.

## Reading Order

1. **`STATE.md`** - where we currently are, what work needs to be done, etc. **Mandatory, always.**
2. **Read on demand only**, do not read everything at once:
   - `adr/` - ADRs: technical decisions + their rationale. Read before changing
     anything fundamental (check first if a decision was already made).
   - `journal/` - previous session logs. Read the last 1-2 entries if `STATE.md`
     lacks sufficient context.
   - `PROMPTS.md` - **for users, not for you.** Agents do not need to read this.

## Cross-Repo Changes

If a task touches more than one repository:

1. Specify in `STATE.md` **before** starting which repositories will be modified.
2. Follow each repository's commit policies; create separate commits if that is the
   project's convention.
3. Record relevant commit hashes, uncommitted changes, and cross-repo dependencies in
   the journal or in `STATE.md`.
4. If cross-repo work stops before completion, clearly document the partially completed
   parts, the impact, and the recovery steps in `STATE.md`.

## Checkpoint Protocol - MANDATORY

**Do not postpone recording context until the end of the session.** Sessions can end
abruptly due to tool limits, quota exhaustion, network issues, or user interruptions—not
because the work is finished. If you wait until the end, those notes will never be written.

**Update `STATE.md` whenever you reach a checkpoint**, which is when any of the following
occurs:

- a meaningful step is completed (not after every single file edit),
- you discover something that changes the plan,
- you hit a dead end,
- you are about to begin the next long step.

Assume your session could terminate in the next second. The question is always: *if I stop
right now, can the next agent pick up where I left off?* If not, write it down first.

## End-of-Session Protocol - MANDATORY

1. **Update `STATE.md`** - status of each repo, what is completed, what is partially done,
   and next steps.
2. **Add an entry in `journal/`** - a new file with a unique name, e.g.,
   `YYYY-MM-DD-HHMM-topic.md`. Append-only.
3. **Write an ADR in `adr/`** if there is a decision that is costly to reverse.
4. Commit context changes to the repository tracking `AGENT/`, if project policy and agent
   permissions allow.

Ready-to-paste prompts to trigger this protocol can be found in `PROMPTS.md` (for humans).

## Status Honesty and Sensitive Data

Report things as they are. If a test fails, state that it failed. If something was skipped,
record that it was skipped along with the reason. Do not store tokens, passwords, private keys,
personal data, or other secrets in this folder. The next agent will take `STATE.md` literally—do
not provide overly optimistic reports.
