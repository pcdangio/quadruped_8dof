# Quadruped8DOF — Development Status

## Current checkpoint

**Checkpoint** — Arduino library skeleton and BasicUsage compile check verified, 2026-12-26. No motion API is implemented.

## Repository baseline

The README, root `CONTRIBUTING.md`, project specification, coding conventions, ignore rules, Doxygen configuration, and provisional Arduino metadata were reviewed together. The local RDK reference was `develop` at `78ceef1`. The repository formatter governs layout where it differs from RDK.

The shared baseline includes the project documentation and development configuration. Local agent instructions and prototype material remain ignored. The MIT license and prototype hashes were unchanged.

## Toolchain and verification

| Check | Verified result |
|---|---|
| `doxygen --version` and `doxygen -x Doxyfile` | Doxygen 1.9.8 accepted the configuration. |
| `doxygen -` with the Doxyfile on stdin and a temporary output directory override | Generated the main page and twelve linked Markdown pages without warnings. Default output is `doc/html/`. |
| `clang-format --version` and `clang-format -style=file -dump-config` | Standalone Ubuntu ClangFormat 18.1.3 accepted the repository configuration. |
| EditorConfig | Python ctypes with libeditorconfig 0.12.7 resolved C++, Markdown, YAML and Makefile settings. No CLI on PATH. |
| `git diff --check` and `git check-ignore -v` | Tracked diff passed. Generated output, build paths, local instructions and prototype are ignored. |
| `arduino-cli version` and `arduino-lint --version` | Arduino CLI 1.6.1 (commit `36efbd95c`) and Arduino Lint 1.3.0 available. See the skeleton checks below. |
| `arduino-cli core list` | Installed cores include `esp8266:esp8266` 3.1.2 and `arduino:avr` 1.8.8. Board support remains unverified. |
| Native test framework | Undecided. No portable behavior to unit test yet. |

## Implementation

| Component | Status |
|---|---|
| Arduino library skeleton | BasicUsage compiled against the local checkout |
| Public API | Not designed |
| Core configuration/data types | Not started |
| Coordinate transforms | Not started |
| Servo hardware abstraction | Not started |
| Servo calibration model | Not started |
| Forward kinematics | Not started |
| Inverse kinematics | Not started |
| Trajectory generation | Not started |
| Open-loop gait engine | Not started |
| Motion sequencing and optional program execution | Not started |
| IMU/closed-loop extension | Future phase |

## Context verification

- Added the [inventory](REFERENCE_INVENTORY.md), [test plan](TEST_PLAN.md) and [five accepted decisions](decisions/README.md). Reconciled the README, contribution workflow, local agent guidance and specification. Updated Doxygen inputs to include these shared pages.
- Inspected the original lesson, SpiderBot Enhanced and Dildz snapshots. ZIP comments identify the GitHub revisions. The extracted ACEBOTT standby table differs from the archive. SHA-256 comparison confirmed that the local prototype matches the external rebuilt sketch. Working behavior is owner-reported. No independent physical measurements or hardware results were established.
- Checked local Markdown links and rendered documentation in a temporary directory. No library builds, unit tests or hardware trials were applicable to this documentation milestone.

## Reference firmware build

On 2026-12-26 at library revision `d441181`, Arduino CLI 1.6.1 (`36efbd95c`) compiled the unchanged [inventoried prototype](REFERENCE_INVENTORY.md) successfully. The temporary copy and the external sketch identified by the prior Arduino build cache both matched the inventory SHA-256. The FQBN below comes from that sketch's cached `build.options.json`. The flashed revision and settings remain unknown.

The build used ESP8266 core 3.1.2, `xtensa-lx106-elf-g++` 10.3.0 and the core's bundled `libraries/ESP8266WiFi` 1.0 and `libraries/Servo` 1.0.2. It did not link Quadruped8DOF. The inventory's earlier build evidence gap is now closed for this configuration only.

Run from the repository root with the ignored prototype available.

```sh
set -e
work=$(mktemp -d)
mkdir "$work/QuadBot_Rebuilt"
cp project/.reference/prototype/QuadBot_Rebuilt.ino "$work/QuadBot_Rebuilt/"
sha256sum "$work/QuadBot_Rebuilt/QuadBot_Rebuilt.ino"
fqbn='esp8266:esp8266:nodemcuv2:led=2,baud=115200,xtal=80,eesz=4M2M,dbg=Disabled,lvl=None____,ip=lm2f,vt=flash,exception=disabled,stacksmash=disabled,wipe=none,ssl=all,mmu=3232,non32xfer=fast'
arduino-cli compile --fqbn "$fqbn" --build-path "$work/build" "$work/QuadBot_Rebuilt"
```

| Region | Bytes used / available | Usage |
|---|---:|---:|
| Flash code (IROM) | 252,360 / 1,048,576 | 24% |
| Static RAM | 30,068 / 80,192 | 37% |
| Instruction RAM including cache | 61,183 / 65,536 | 93% |

Instruction RAM includes 32,768 bytes reserved for cache and 28,415 bytes of code. The core's `elf2bin.py` emitted Python `SyntaxWarning` messages for the escape sequence `\s` on lines 54 and 73. Compilation exited 0. Runtime memory and timing were unmeasured. No upload or hardware trial was performed. There are no native tests or library examples yet.

## Arduino library skeleton

Added the public entry header and source under `src/`, the BasicUsage example and a compile test. The metadata exposes the header and Doxygen reads `src/`. The sketch only includes the library. No public types or operations were added.

From the repository root, the following checks passed.

```sh
sh tests/arduino/compile_basic_usage.sh
g++ -Wall -Wextra -Werror -pedantic -fsyntax-only src/Quadruped8DOF.cpp
clang-format --dry-run --Werror src/Quadruped8DOF.{h,cpp} examples/BasicUsage/BasicUsage.ino
doxygen Doxyfile
git diff --check
```

- Arduino CLI 1.6.1, ESP8266 core 3.1.2 and Xtensa GCC 10.3.0 (GNU++17) built `esp8266:esp8266:nodemcuv2` with default options and no external dependencies. The test uses a temporary build directory because the default cache was read-only. It checks the local `src` path in Arduino CLI's `libraries.cache`.
- Flash code used 231,620 / 1,048,576 bytes, static RAM 28,008 / 80,192 bytes and instruction RAM including cache 59,143 / 65,536 bytes. The two core Python warnings recurred. These are whole-sketch totals. The reference firmware does not depend on the skeleton, so it was not rebuilt.
- Host GCC 13.3.0 checked syntax only. ClangFormat 18.1.3 passed and Doxygen 1.9.8 generated documentation without warnings. No native unit tests, uploads or hardware trials were applicable.

Arduino Lint 1.3.0 flagged the literal directory name `.` (LS003) and ignored prototype sketch (LD003) in the working tree. The library and example passed with zero warnings or errors in a named snapshot excluding ignored files. Lint requires network access for its index.

```sh
snapshot=$(mktemp -d)
mkdir "$snapshot/quadruped_8dof"
git ls-files -co --exclude-standard -z | tar --null -T - -cf - | tar -xf - -C "$snapshot/quadruped_8dof"
arduino-lint --project-type library "$snapshot/quadruped_8dof"
```

Before release, replace the placeholder email, validate supported architectures and run Library Manager submission checks.

## Next milestone for approval

Review portable core types, coordinate frames and positive joint directions, and select a native test framework before implementing the affected interfaces and tests.

## Update policy

For each milestone, record only verified outcomes:
- Date/checkpoint.
- Files or components added/changed.
- Exact build/test commands and results.
- Known limitations or blockers.
- Next agreed task.

Do not use this file as a running conversation transcript or duplicate the full project specification.
