# AGENTS.md

Read by every coding agent (Claude Code, Codex, others). `CLAUDE.md` starts
with `@AGENTS.md`. Keep this file short; move detail to `docs/`.

## Project
exo-elec/opendbc, branch `claude/ngp10-byd-4b203ff`: opendbc `4b203ff` plus the
BYD Atto 3 port backported from openpilot `dev/EDP10`. openpilot `dev/NGP10`
(a Chinese comma 3 clone) pins this branch's commit `b68a9485` as its
`opendbc_repo`. NGP10 cannot move to opendbc `master`: newer pandas dropped the
STM32F4 "dos" panda the comma 3 uses. This branch must never be deleted.
`master` is the general project branch and has its own notes.

## Owner
Tee tests on real hardware and does not review code. Agents review each
other. Ask Tee only for hardware results or decisions; record every answer
in `docs/DECISIONS.md` so nobody asks twice.

## Commands
- Verify (must pass before every push): `scripts/verify.sh`
- Build: `scons -j$(nproc)` (with `PYTHONPATH` set to the repo root)
- Tests: `python3 -m pytest opendbc/safety/tests/test_byd.py opendbc/can/tests`; full: `./test.sh`

## Git rules (hard rules, also enforced by `.claude/hooks/guard-git.sh`)
1. At start and on every resume: `git fetch --all` (no prune), read the latest
   note in `docs/handoff/`, then claim your files in it.
2. Work on a local working branch. Do not create new remote branches.
3. Before push: fetch again, merge the latest `claude/ngp10-byd-4b203ff` into
   your branch, run `scripts/verify.sh`, then push into
   `claude/ngp10-byd-4b203ff`. No rebase of pushed commits.
4. Never force-push. Never delete anything: no branch or tag deletion,
   no `reset --hard`, no `clean -f`.
5. Push small, at least once per work session, so the other agent sees it.
6. Review-only work never merges or pushes.
7. After a push that openpilot should use, bump `opendbc_repo` on openpilot
   `dev/NGP10` and merge forward there.

## How to work (owner, 2026-12-29)
1. Size: a 1-2 line fix is done directly. Bigger work gets a short plan first, to save credits.
2. Tee approves the plan before coding only for code that moves the car: safety modes and limits,
   control and actuation limits, driver monitoring, and commands from NavPilot to openpilot.
   Everything else keeps going without asking.
3. The reviewer is read-only and never deletes, skips or weakens a test to make it pass.
4. Circuit breaker: after 3 failed fix rounds on the same problem, stop, write the handoff
   (what was tried, what failed, the next idea) and move on.
5. Context: at about 60% of the context window, write the handoff and continue in a fresh session.

## Skills: use them without being asked
- Start of session, resume, after compact: `resume-work`
- Before any non-trivial approach, after 2 failed tries, before "done": ask the `advisor` subagent
- Task names a metric, or "faster / smaller / more accurate": `improve-loop` (host tests or replay only;
  never improve a metric by loosening a safety limit or a test; `safety-gate` still applies)
- Ready to push: `merge-forward` (it calls `peer-review`, and `safety-gate` for safety modes and limits)
- Before stopping or at ~60% context: `handoff`
- Repo-specific: `safety-gate` (safety modes, limits, anything that moves the car), `road-test-card`

## Review
Before pushing, a fresh-context reviewer (subagent `reviewer`, or the
`peer-review` skill) checks the diff. Approve when it clearly improves code
health; fix any blocking finding first.

## Handoff (write before stopping)
File: `docs/handoff/YYYY-MM-DD-<agent>.md`, using the `handoff` skill.

## Language
Everything in the repo is in English: code, comments, commits, docs.

## Safety
Changes under `opendbc/safety/` or `opendbc/car/byd/` need the `safety-gate`
skill: the safety tests must pass and new behaviour needs new tests. BYD
steering is allowed only while controls are allowed (no ALKA). Never weaken
actuation limits.
