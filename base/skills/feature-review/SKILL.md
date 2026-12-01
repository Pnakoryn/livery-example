---
name: feature-review
description: Review what a product does against what its users need, by driving every user task in the running program: what works, what is broken, what is missing, what nobody needs. Use for a "feature review", "functionality review" or "product review", when asked "what is missing" or "what should we build or cut next", or before planning a milestone. Bugs in a diff are the job of the code review; the look of pages is not covered here.
---

# feature-review

Judge the product by its tasks, in the running program. The review is done when every task in
the inventory has a verdict backed by something you ran in this session, and the findings are
grouped into proposed issues. It changes no code and files nothing.

## 1. Inventory the tasks

Write the list before running anything: one line per task, in the user's words ("add a contact
and find it again", not "POST /contacts"). Take it from three sources and note where they
disagree:

- **Promised**: the README, the design doc, the roadmap, closed feature issues.
- **Reachable**: the entry points in the code (routes and navigation, CLI subcommands and flags,
  API endpoints, scheduled jobs).
- **Expected**: what a user of this category of product assumes exists. Name two or three
  comparable products and list what each does that this one does not.

Group the tasks: first run and setup, the daily task, the occasional task, recovery (something
went wrong: undo, retry, explain why), leaving (export, uninstall, switch off). Mark the three
to five tasks the product exists for: they get the deepest run.

Large products: one subagent per task group, each given this file's path, its task list and
how to start the program; it returns findings in the format of step 3.

## 2. Run every task

Use the project's dev or dry-run instance (its docs say how to start it). A production system is
read-only: observe real data there, change nothing.

For each task, start where a user starts (a fresh instance for setup tasks) and go to the
outcome the user wanted, not to the last screen. Then, for the core tasks, run the unhappy
paths: wrong input, the dependency down or slow, the same action twice, an interrupted run,
empty data, a lot of data.

Record per task: the steps taken, what the user had to know that the product did not tell
them, and the evidence (command and output, URL and screenshot, log line).

Verdicts:

- **Works**: outcome reached, on the unhappy paths too.
- **Broken**: outcome not reached, or reached wrong. Give the shortest reproduction.
- **Rough**: reached, with a detour, a guess, or a look into logs or code.
- **Missing**: promised or expected, not reachable. Say which source asked for it.
- **Unneeded**: reachable, serves no task in the inventory, or duplicates another way to do
  the same thing. A candidate to cut, hide or merge.
- **Unverified**: could not be run here. Say what it needs.

Check four things across tasks: the docs match the behaviour; each setting changes what it
says it changes; the product explains its own decisions (why it did or did not act) without
the user reading logs; two entry points to the same task (UI and CLI, UI and API) agree.

## 3. Report

```markdown
| Task | Group | Verdict | Evidence |
|---|---|---|---|
...
### Findings
- [P1] <name>: <task>. Seen: <what happened, with the reproduction or `file:line`>.
  Expected: <what and who says so>. Proposal: <fix, build, cut or document>.
### Missing, by source
- <feature>: promised in <doc> / expected from <comparable product>. Worth it? <one line>
### Cut candidates
- <feature>: <why no task needs it>, <what removing it saves>
### Keep
- <what works well and should stay as it is>
```

Severity: **P0** a core task fails or data is lost. **P1** a task fails or gives a wrong
result. **P2** rough, with a workaround. **P3** polish; keep these few.

Then group the findings into proposed issues, P0 and P1 first, each with a "done when" line, and
show them to the person you work for. What to build and what to cut is their decision: give a
recommendation per item and the cost of saying no. Filing the issues is a separate step, done
only when asked.
