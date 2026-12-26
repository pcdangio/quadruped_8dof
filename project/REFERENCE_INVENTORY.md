# Engineering reference inventory

This inventory separates source inspection from build results and physical evidence. Archive names identify local material outside the repository. ZIP comments identify the downloaded GitHub snapshots. The upstream links identify projects and may change. Keep reference material outside the distributed library. Study the behavior and implement independently. Review rights and attribution for each file before any proposed reuse. The library's MIT license does not establish rights to external material.

## Third-party implementations

### ACEBOTT QD020 original firmware

- **Location and revision.** Local `English.zip`, under `English/Arduino(Experienced  Learner)/2.Arduino program/Lesson 8/8.1app_control/`. The bundled tutorial filename says V1.7. Firmware release, download URL and commit require verification.
- **Study.** `8.1app_control.ino` dispatches app commands. `text.h` contains servo poses, timed action tables, pulse conversion and the interpolating `Servo_PROGRAM_Run`. Compare sequencing and the effect of blocking delays on command handling. Board wiring, servo conventions and the phone protocol belong to the firmware.
- **Snapshot distinction.** The sketch matches the extracted copy. The archived header uses two steps for program 1, centering then standby. The extracted header retains only centering. Confirm which was flashed before comparing startup behavior.
- **Rights and evidence.** No applicable firmware license identified. Verify permission before reuse. Inspected locally without compiling or reproducing movement.

| Local file | SHA-256 |
|---|---|
| Sketch in both copies | `6569d0d59fd237f2a71bb56871aa050d1e8f6eb7b9ac81ce41208e9171186df3` |
| Archived header | `6ee387d9fff56adce54cae090aeee41708d8d609a8380b9b11b7f9ff8337a8fe` |
| Extracted header | `0b3bb1a3179338c12ddb2a7a555b56b674668f8b37f2828044ba7adaa31b41ac` |

### SpiderBot Enhanced

- **Source.** [pixare40/SpiderBot-Enhanced](https://github.com/pixare40/SpiderBot-Enhanced), local `SpiderBot-Enhanced-master.zip`, revision `13433508274e2a2625d43441e774a47ee8c06201`.
- **Study.** Compare leg and robot responsibilities in `include/RobotConfig.h`, `src/Leg.cpp` and `src/Robot.cpp`. Inspect reach checks, angle constraints, timed moves and phase coordination.
- **Limit.** The inverse solver uses X and Z with a planar two-link model. Its 3D input does not establish lateral reach or compatibility with yaw-pitch geometry. Check achieved positions after limiting angles.
- **Rights and evidence.** Archive LICENSE says MIT, copyright 2024 SpiderBot Enhanced Project. Preserve copyright and permission notices for covered copies or substantial portions. Inspected source only. Gait performance and hardware compatibility remain unverified.

### Dildz

- **Source.** [Dildz QD020 lessons](https://github.com/Dildz/ACEBOTT-QD020-Quadruped-Bionic-Spider-Robot-Lessons), local `ACEBOTT-QD020-Quadruped-Bionic-Spider-Robot-Lessons-main.zip`, revision `148d3c7dc0e0ec61b44f481faef8aee54877c28e`.
- **Study.** Compare Lesson 1 projects `1.3_zero_0` and `1.4_storage` (each has `src/main.cpp`) with Lesson 8 `8.1_app_control_custom/src/main.cpp` and its `lib/Movement_Driver/src/Movement_Driver.cpp`. Study per-build zero adjustment, storage boundaries and elapsed-time movement sequencing. Fixed poses and channel ordering depend on the build. PlatformIO project settings are external references only.
- **Rights and evidence.** Root LICENSE says MIT, copyright 2025 Dildz. Preserve copyright and permission notices for covered copies or substantial portions. The bundled FluxGarage_RoboEyes directory includes GPLv3 license text. Check individual dependencies, vendor-derived material and manuals separately. Archive layout and movement driver inspected. No build, calibration or walking results reproduced.

## Local engineering evidence

### Rebuilt QD020 firmware

- **Location.** Ignored `project/.reference/prototype/QuadBot_Rebuilt.ino` matches the external `QuadBot_Rebuilt/QuadBot_Rebuilt.ino`. SHA-256 `b3fb9e2beb0bf3a321d51fdaf0aba6c952d9f5f9ad3ecea18a2eab828c132777`. Commit and flashed revision require verification.
- **Study.** Inspect `jointPulse`, `applyPose`, `addGait`, `tickMotion` and `handleDisconnect` for direction mapping, timed interpolation, diagonal sequencing, cancellation and bounded command handling. The stored pose describes commands. Lateral travel is approximate in the sketch's own description.
- **Rights and evidence.** Owner reports working firmware. File identity and source behavior were checked independently. Board options, build and observed motion remain unreproduced here. No separate license identified. Confirm provenance and reuse permission. Keep credentials, networking, channel assignments and pose tables private to firmware.

### Physical measurements and servo observations

The local prototype header, joint configuration and pulse conversion are the available observation leads. Its flat-H reference at 1500 µs is a build-specific assumption. The sketch labels its linear conversion approximate and its travel limits subject to verification. Its direction signs come from prior motion logic. None supplies measured travel, safe limits or a transferable mechanical zero.

No independent physical dataset was found in the project. Measurement record location, revision, instrument accuracy, usage permission and raw observations require verification. The QD020 assembly manual in the English package and the MG90S datasheet in the Dildz archive are leads only. Verify the installed part and document revision before using manufacturer data. Redistribution rights are unverified.

Record robot revision, date, operator, instrument, datum, units, load, repeated readings and uncertainty with each measurement in the firmware project. Link the resulting revision here. Obtain shoulder locations, axes, pivot-to-pivot and distal contact dimensions, mounting offsets, and per-joint direction, zero, bidirectional pulse-angle samples and approved travel limits. Keep measured values, manufacturer data and estimates separate. See the [test plan](TEST_PLAN.md) for validation.
