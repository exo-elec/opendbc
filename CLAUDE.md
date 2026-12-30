# CLAUDE.md

Notes for Claude Code and other agents working on exo-elec/opendbc.

## How to work (owner, 2026-12-29)
1. Size: a 1-2 line fix is done directly. Bigger work gets a short plan first, to save credits.
2. Tee approves the plan before coding only for code that moves the car: safety modes and limits,
   control and actuation limits, driver monitoring, and commands from NavPilot to openpilot.
   Everything else keeps going without asking.
3. The reviewer is read-only and never deletes, skips or weakens a test to make it pass.
4. Circuit breaker: after 3 failed fix rounds on the same problem, stop, write the handoff
   (what was tried, what failed, the next idea) and move on.
5. Context: at about 60% of the context window, write the handoff and continue in a fresh session.

## Skills (2026-12-29)
Use the repo's skills without being asked: `resume-work` at start, the `advisor` subagent before a
non-trivial approach, `improve-loop` for a metric (host tests or replay only, never by loosening a
limit), `merge-forward` to push, `safety-gate` for safety modes and limits, `handoff` before stopping.
The skill files live on the branch openpilot `dev/NGP10` uses (`claude/ngp10-byd-4b203ff`).

## Git workflow (owner's rule)

- Working branches stay local. Do not create new remote branches.
- Fetch first, commit, merge forward and push into the main branch you work on.
- Never rebase, rewrite history, force-push or delete a branch.
- Leave a short handoff note in the commit message or docs for the next agent.
- Everything written in this repo is English.

## Which opendbc each openpilot branch uses

| openpilot branch | opendbc | Notes |
|---|---|---|
| `dev/NGP10` (comma 3 clone) | `claude/ngp10-byd-4b203ff` (b68a9485) | 4b203ff plus BYD Atto 3 backported from EDP10. Must stay: newer pandas dropped the STM32F4 "dos" panda the comma 3 uses, so NGP10 cannot move to master. |
| `dev/EOP10`, `dev/01M`, `dev/02M` | none | No opendbc_repo or panda; socketd speaks its own protocol. |
| `dev/EDP10` | vendored in its tree | DragonPilot 0.10.0 car-protocol baseline (BYD, Chery). |

## Safety and brand numbers

- On the NGP10 branch, BYD is `byd @35` in car.capnp and `SAFETY_BYD 35U`.
- comma's openpilot v1.0 opendbc (66b40028) also uses byd @35, but its @36-38
  are volvo/bmw/mg, while exo master uses chery/mg/gwm. Check the numbers
  before porting between them.
- On the NGP10 branch, BYD steering is allowed only while controls are
  allowed (no ALKA).

## Product architecture

- NavPilot is the planner: it uses its own GPS hardware and sends commands to
  openpilot. openpilot drives the car and reports what it sees back.

## Integration check (2026-12-30)
openpilot `docs/integration/INTEGRATION_CHECK_2026-12-30.md` (every `dev/*`) section 2a reviewed the NGP10 BYD
port at `b68a9485`: stock camera frames are forwarded untouched while disengaged, longitudinal stays stock, BSD is
read from `0x418`; stock AEB/FCW are not decoded. No change needed here.
