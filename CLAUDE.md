@AGENTS.md

# CLAUDE.md

The owner's five working rules (2026-12-29) are under "How to work" in `AGENTS.md` (imported above).
Skills run without being asked: see "Skills" in `AGENTS.md`.

Branch notes for `claude/ngp10-byd-4b203ff` (see also `CLAUDE.md` on `master`).

- BYD is `byd @35` in `car.capnp` and `SAFETY_BYD 35U`. comma's openpilot v1.0 opendbc (`66b40028`) also uses byd @35,
  but its @36-38 are volvo/bmw/mg, while exo `master` uses chery/mg/gwm. Check the numbers before porting.
- The BYD checksum lives in `opendbc/can/dbc.py` (`BYD_CHECKSUM`); ALKA and DragonPilot `dp_params` were removed.
- panda `3dc2138` (pinned by openpilot `dev/NGP10`) builds this branch for F4 and H7.
- Product architecture: NavPilot (Android app on the T-Box, own GPS) does all navigation and commands openpilot;
  openpilot drives the car and reports what it sees.
