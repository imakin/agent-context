# Ready-to-Paste Prompts

> This file is for **humans**, not for agents. It contains copy-pasteable prompts to ensure
> agents read and properly maintain the `AGENT/` folder.

## Why are prompts still needed?

The README serves as the framework entry point. Prompts are still necessary because agents do
not always read project documentation automatically, context can be lost during long sessions,
and record-keeping is easily overlooked without explicit instructions.

The prompts below address these three gaps. Only #1 and #2 are used on a daily basis;
the rest are situational.

---

## 1. Starting a Session

The single opening prompt, used for all scenarios—whether starting a fresh session or
continuing work from another agent. The agent determines which scenario applies from `STATE.md`.

```
Read AGENT/README.md, AGENT/STATE.md, and the latest 1-2 entries in AGENT/journal/
before doing anything, then follow the instructions within.

You are likely continuing work from another agent. Do not start from scratch, and
do not repeat approaches already documented as failed in the journal. If documents
and code conflict, report it to me first before modifying anything.

Before starting, summarize in 3 sentences: where we are, what is pending/incomplete,
and what the next steps are.

This session may be cut short at any time due to quota limits. Update STATE.md at every
checkpoint; do not wait until the end of the session.
```

The "3-sentence summary" requirement is not a pleasantry—it is proof that the documents
were genuinely read, rather than just claimed to be read. **If the summary is off, stop the
agent and make it re-read before touching any code.**

## 2. Checkpoint (Mid-Session)

When a step is completed, or when you feel quota/context is running low:

```
Checkpoint: update AGENT/STATE.md now to reflect the current state.
```

This is the one you will use most often. It is cheap and saves sessions from sudden termination.

## 3. Ending a Session

```
Close the session following the protocol in AGENT/README.md: update STATE.md, write a new
journal entry, add an ADR if any significant decisions were made, and commit context changes
if project policy and authorization permit.
```

## 4. Periodic Audit (Occasional, e.g., every few sessions)

```
Audit the AGENT folder: compare document contents against code, Git status/history,
configuration, and available verification results. Report what is outdated, what is missing,
and what is redundant. Do not apply fixes yet—wait for my approval.
```

This prevents document rot. Without audits, `AGENT/` will gradually accumulate stale
information, which is more dangerous than having no documentation at all.
