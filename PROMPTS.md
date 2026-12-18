# Ready-to-Paste Prompts

> This file is for **humans**, not for agents. It contains copy-pasteable prompts to ensure
> agents read and properly maintain the `agent-context/` folder.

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
Read agent-context/README.md and agent-context/STATE.md before doing anything, then
follow the instructions within.

You are likely continuing work from another agent. Do not start from scratch, and
do not repeat approaches already documented as failed in agent-context/. If documents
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
Checkpoint: update agent-context/STATE.md now to reflect the current state. Keep it concise.
```

This is the one you will use most often. It is cheap and saves sessions from sudden termination.

## 3. Ending a Session

```
Close the session following the protocol in agent-context/README.md: update STATE.md, write a new
journal entry, add an ADR if any significant decisions were made, and commit context changes
if project policy and authorization permit.
```

## 4. Periodic Audit (Occasional, e.g., every few sessions)

```
Audit the agent-context folder: compare document contents against code, Git status/history,
configuration, and available verification results. Report what is outdated, what is missing,
what is redundant, and whether STATE.md is still a concise snapshot with no superseded
content left in it. Do not apply fixes yet—wait for my approval.
```

This prevents document rot. Without audits, `agent-context/` will gradually accumulate stale
information, which is more dangerous than having no documentation at all.

## 5. Starting a Coordinator Session

Use this instead of #1 when one agent should coordinate sub-agents rather than implement
directly:

```
Read agent-context/README.md, agent-context/STATE.md, and agent-context/COORDINATION.md
before doing anything. In this session you are the coordinator: delegate implementation
and verification to sub-agents as COORDINATION.md describes, check their evidence
yourself, and keep STATE.md updated at every checkpoint.

Before starting, summarize in 3 sentences: where we are, what is pending/incomplete,
and what the next steps are.
```
