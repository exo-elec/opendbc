# CLAUDE.md

Notes for Claude Code and other agents working on exo-elec/opendbc.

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
