# Quadruped8DOF — Project Specification

## 1. Purpose

Develop a reusable Arduino library for hobby-servo quadruped robots that share a defined eight-degree-of-freedom mechanical topology. The library should provide a sound foundation for smooth open-loop locomotion first, with a compatible path to future IMU-assisted closed-loop stabilization.

The ACEBOTT QD020 is the first target robot used to validate the library. The library itself must remain generic and useful to other robots with the same leg topology.

## 2. Scope and repository boundaries

This repository owns:

- Generic robot configuration and geometry types.
- Coordinate-frame and transform utilities.
- Forward and constrained inverse kinematics.
- Servo-output abstractions.
- Per-joint servo calibration models.
- Foot trajectories and gait generation.
- Motion interpolation and sequencing.
- Optional generic program execution facilities, if justified by the architecture.
- Native tests, Arduino examples, and library documentation.

This repository does not own:

- Complete QD020 firmware sketches or QD020 GPIO assignments.
- ACEBOTT's legacy phone-app network protocol.
- QD020-specific Wi-Fi/server setup.
- The robot-independent graphical control/programming webapp.
- Robot-specific JSON capability profiles or transport adapters.
- Multi-repository development orchestration.

Those components belong in separate robot, webapp, and integration repositories. The library may expose generic interfaces that those projects can use.

## 3. Target mechanical topology

The initial supported topology is:

- Four legs attached to a common body.
- Two actuated joints per leg.
- A proximal shoulder/hip yaw joint.
- A distal knee pitch joint.
- Eight hobby-servo actuators total.

The topology is not a claim that every foot position in three-dimensional space is reachable. Kinematics must represent the actual two-joint geometry and its constrained workspace.

Limit the initial solver to this yaw-pitch family. General spatial mechanisms require separate review. Other robots with this topology should be supported through configuration, not forks of the core algorithms.

## 4. Configuration and robot independence

Robot-specific physical properties must be supplied by configuration, including:

- Body reference frame and dimensions relevant to the model.
- Shoulder-joint locations.
- Proximal and distal link lengths.
- Joint-axis directions and mounting transforms.
- Per-leg mirroring/orientation.
- Servo channel mapping through a hardware adapter.
- Per-joint direction, zero offset, calibration curve, and safe travel limits.

Do not bake QD020 pin assignments, chassis dimensions, servo zero offsets, or calibration values into generic algorithms.

Distinguish measured values, manufacturer specifications, estimates, and assumptions. Record provenance and confidence for physical measurements.

## 5. Coordinate conventions and units

Initial project conventions:

- Right-handed body frame with X forward, Y left, and Z up. Positive rotations follow the right-hand rule about each documented positive axis.
- Lengths: millimeters.
- Internal angles: radians.
- User-facing durations: seconds.
- Servo pulse widths: microseconds.

Before exposing transforms, document the body origin, local frames, joint zeros, axis signs, leg identifiers and ordering, mirroring, and source and destination of every transform. Revisit these conventions only through an explicit architecture decision before public APIs depend on them.

A servo's electrical midpoint is not necessarily a joint's mechanical zero. Do not assume 1500 microseconds corresponds to a flat-H pose or any universal mechanical pose.

## 6. Functional goals

### 6.1 Core motion foundation

The library should ultimately support:

- A neutral/reference pose and named poses.
- Body velocity commands: forward, lateral, and yaw rate.
- Configurable gait selection.
- Adjustable walking speed.
- Smooth acceleration and deceleration.
- Smooth transitions while continuing in the same direction.
- Smooth transitions between forward, backward, lateral, and rotational motion.
- Foot trajectory generation and leg phase coordination.
- Explicit reporting of invalid or unreachable foot targets.

The initial gait set should be selected based on stability, achievable workspace, and validation on the target hardware. Do not promise a gait is supported until it has been implemented and tested.

### 6.2 Servo calibration

The library should support per-joint calibration, including:

- Mechanical zero pulse.
- Direction/sign.
- Independent scaling on either side of zero.
- Conservative safe pulse and angle limits.
- Optional multi-point calibration if justified by measured servo behavior.

Calibration calculation must be separate from persistence. A storage abstraction should allow robot firmware to select EEPROM emulation, flash, or another suitable mechanism. Persistence must occur only on explicit save/commit, not continuously while nudging servos.

### 6.3 Future closed-loop operation

Open-loop and future IMU-assisted closed-loop locomotion must share the same:

- Robot geometry and coordinate frames.
- Kinematics.
- Servo calibration.
- Foot trajectory and gait representation.
- Motion command interface.

The future feedback controller should apply corrections to the shared locomotion pipeline. It should not require a separate gait implementation.

IMU estimation and closed-loop stabilization are out of the initial implementation scope.

## 7. Software architecture

Keep these concerns separate:

1. Core data types and configuration.
2. Coordinate transforms and kinematics.
3. Servo output and calibration.
4. Foot trajectories and gait generation.
5. Body motion commands and interpolation.
6. Motion sequencing and, if justified, bounded program execution.
7. Optional sensor estimation and feedback.
8. Platform-specific hardware adapters.

Keep the portable core, including kinematics and motion planning, independent of board APIs and servo drivers. During development, `architectures=esp8266` identifies the provisional QD020 target. Claim support and release architecture metadata only after compilation and testing.

Use non-blocking operation suitable for a regularly serviced embedded loop. Keep time-critical paths bounded and avoid dynamic allocation where practical.

### 7.1 Responsibilities and state

Geometry describes dimensions, mounting transforms, and mechanical axes. Kinematics relates joint angles to foot positions. Calibration maps angles to actuator commands. Hardware mapping assigns logical joints to channels, and a narrow output adapter delivers commands. Apply mechanical mirroring and electrical direction in their respective layers exactly once. Keep robot-specific adapters and measured values in firmware.

Distinguish the requested motion, computed joint targets, limited or calibrated commands, and last successfully issued commands. Describe measured state only when supplied by actual feedback. Open-loop velocity commands express intent. Report limitations when the configured mechanism cannot realize a requested motion, including lateral travel.

### 7.2 Initialization and failure handling

- Validate geometry, channel assignments, calibration, and output readiness before enabling motion. Define behavior before initialization and after failed initialization. Never select an implicit startup pose or move a joint merely by constructing an object.
- Validate external values, including finiteness and ranges, before they influence outputs. Enforce per-joint angle limits and final pulse limits on every command path. Check a complete target before issuing it.
- Distinguish invalid inputs, geometrically unreachable targets, joint-limit violations, constrained results, and exact solutions. If projection is supported, report the resulting position and residual error in the documented frame and units.
- Specify cancellation, interruption, fault reporting, and recovery before implementing output. Report partial writes without treating a whole pose as delivered. Review hold, release, and reposition behavior with the hardware integrator. No single response is assumed safe for all robots.
- Validate loaded calibration for compatibility, completeness, integrity, and physical bounds before use. Reject invalid records and report the failure. Use a narrow storage interface. Never write flash or EEPROM in the update path. Save only on explicit request.

### 7.3 Timing and resources

Use non-blocking initialization and periodic servicing in the Arduino `begin()` and `update()` style. Keep network waits, user-input waits, and long delays outside the library. Document clock units, expected service cadence, monotonic elapsed-time handling across rollover, and behavior after irregular or excessive delays. Make timing reproducible in host tests and bound catch-up work per call.

Avoid dynamic allocation in time-critical loops. Prefer fixed-size structures and bounded queues with defined overflow behavior. At applicable milestones record flash and static RAM use, significant stack use, allocations, queue or program capacity, and update time when measurable. Identify unmeasured costs and defer numerical budgets until the target is verified.

Avoid speculative abstractions. Before proposing a third-party dependency, explain the need, license, setup cost, flash and RAM impact, and alternatives.

## 8. Interfaces to external products

The robot-independent webapp will be maintained in a separate repository. Each robot will provide its own profile/manifest describing available capabilities, programmable blocks, parameters, constraints, and protocol adapter.

Do not couple this library to a particular webapp JSON schema, Blockly implementation, phone app, network transport, or packet format.

A generic program representation/executor may be considered later, but only after the motion API is stable and with bounded resource use, versioning, validation, cancellation, and non-blocking execution.

## 9. Build, portability, and testing

- This is a conventional Arduino library with `library.properties` at the repository root.
- Use Arduino CLI; do not introduce PlatformIO.
- Keep library code under `src/` and small library examples under `examples/`.
- Keep the portable core desktop-compilable. Test transforms, forward and constrained inverse kinematics, calibration, trajectories, gait phases and transitions, and any program validation natively. Cover boundaries, invalid inputs, timing rollover, and failure paths.
- Compile Arduino examples for each declared supported architecture and verify relevant dependent firmware sketches separately. Record compiler language support before choosing a minimum C++ standard.
- Add regression tests for defects.
- Report exact commands and actual results.
- Do not claim support for a board architecture without successful compile validation.

## 10. Non-goals

The initial library is not intended to:

- Support arbitrary robot topologies beyond the defined two-joint-per-leg quadruped without a separate architecture extension.
- Provide arbitrary 3D foot positioning unsupported by the mechanics.
- Replace a robot's firmware application or transport protocol.
- Implement the webapp or its robot profiles.
- Assume hobby servos provide joint feedback.
- Implement IMU-based stabilization before the open-loop foundation is complete.

## 11. Acceptance principles

The [architecture records](decisions/README.md) explain the established choices. Use the [test plan](TEST_PLAN.md) to determine the evidence required for each claim. Physical behavior requires independent observation. A capability is considered implemented only when all of the following hold.

- Its API and assumptions are documented.
- Its implementation is covered by relevant tests.
- Boundary and failure behavior are defined.
- All applicable tests and builds have passed, including hardware and functional checks for physical claims.
- The current `project/STATUS.md` records the verified state.

## 12. Decisions requiring explicit review

Do not silently decide the following in implementation:

- Exact public API and class/type names beyond the agreed naming conventions.
- Detailed leg coordinate frames and positive joint rotation directions.
- Exact kinematic equations and assumptions for the physical leg geometry.
- Native test framework and dependency.
- Servo driver abstraction details and supported output backends.
- Calibration serialization format and storage ownership.
- Gait set, trajectory shapes, and transition policy.
- Generic program representation and its relationship to robot-specific profiles.
