# Owner decisions

Tee's answers, so no agent asks twice. Newest first.

## 2026-12-29
- Skills pack v2: skills used without being asked (`AGENTS.md` "Skills"); added `improve-loop` and the `advisor`
  subagent. No `scrutinize` here (no UI).
- Workflow: five rules in `AGENTS.md` ("How to work"): size tiers, plan approval only for code that moves the car,
  read-only reviewer that never weakens tests, stop after 3 failed fix rounds, handoff at about 60% context.

## 2026-12-20
- Git: local working branches; fetch first; commit and push into the existing branch without asking; no new remote
  branches; never rebase, force-push or delete. "All repos merge forward."
- Everything written in repos is English. Agents review each other; Tee tests on hardware.
- BYD Atto 3 for openpilot `dev/NGP10` lives on this branch (backport onto `4b203ff`, ALKA removed). Keep the branch.
- Left for Tee, not applied by agents: GitHub CI and holding safety merges until a road test.

## Open for Tee
- Hardware test on the comma 3 clone: flash panda, check the BYD fingerprint, steering stops on disengage, angle limits.
