# Verification and acceptance plan

Use the [specification](PROJECT_SPEC.md) to select applicable checks for each change. This is a plan. Record actual outcomes in [status](STATUS.md) and link detailed evidence. A host result supports a calculation, a compile supports a build configuration, and physical claims require observed behavior.

## Evidence and pass rules

Record the revision, requirement, setup, inputs, expected outcome, command or procedure, raw observations, units, worst discrepancy, applicable threshold and result. Include seeds for generated cases and add a regression case for each defect. Identify skipped or blocked cases. An unmet invariant fails the case. A pending numerical threshold blocks the corresponding acceptance claim even if exploratory measurements exist. Agree thresholds before running acceptance trials and keep characterization data separate from validation data.

## 1. Native unit tests

Run the portable core on a desktop with controlled time, recording output adapters and simulated storage. Framework selection remains open. Test every leg and both joint directions with synthetic configurations clearly identified as fixtures.

| Capability | Exercise | Required outcome |
|---|---|---|
| Frames and forward kinematics | Identity, axis rotations, inverse transforms, mirrored mounts, independently calculated reference poses | Correct handedness, signs and units. Compare positions with reference values and round trips within approved error. |
| Constrained inverse kinematics | Forward-map known configurations, solve and forward-map again. Test workspace boundaries, off-surface points, joint limits, degenerate geometry and nonfinite inputs | Verify achieved position even where multiple configurations exist. Distinguish invalid, unreachable, limited, constrained and exact results. Check reported residual if projection exists. No false exact success. |
| Calibration and limits | Zero, offsets, asymmetric slopes, reversal, endpoints, values just outside each boundary and invalid records | Correct direction and monotonic mapping on each side. No delivered angle or pulse beyond its configured limits. No double reversal. |
| Startup, faults and state | Construct, request motion before readiness, fail initialization, inject an invalid joint into a pose and simulate partial writes | No implicit motion or dispatch of an invalid pose. Report failures and distinguish requested, limited and issued commands. Never report inferred position as measured. |
| Storage | Load truncated, corrupted, incompatible and out-of-range records. Simulate failed saves and repeated updates | Reject invalid records, report failures and observe zero persistent writes during updates or before explicit save. |
| Trajectories and gaits | Sample endpoints and both sides of segment boundaries, phase wrap, start, stop, speed changes, reversals and mid-cycle command changes | Verify phase ordering and endpoint behavior against the reviewed gait. Compare position jumps and velocity changes against approved bounds. Check intermediate joint limits. |
| Timing and sequencing | Replay regular, irregular, repeated and wrapping timestamps, long stalls, cancellation and queue overflow where applicable | Equivalent elapsed intervals across rollover give equivalent progress. Verify bounded catch-up and agreed cancellation and overflow behavior. If an executor is approved, test malformed and oversized programs. |

## 2. Arduino compile tests

For each proposed architecture build the small examples and relevant compile fixtures against the local checkout using the [contribution procedure](../CONTRIBUTING.md). Compile dependent robot firmware separately. Record CLI, compiler, board core, FQBN, board options, dependencies and selected library path. Require successful exit for each applicable build with the intended checkout. Investigate new diagnostics. Capture flash and static RAM totals and compare with the same sketch and options at baseline. Report unmeasured costs separately.

## 3. Hardware-in-the-loop tests

Use a recorded board, firmware revision, mapping, calibration revision and instrument setup. Review the hardware-specific stop and fault procedure before energizing actuators. Begin with output capture and disconnected actuators. Never explore invalid commands or unknown mechanical endpoints on a loaded robot.

- Capture startup, invalid-input, cancellation and fault traces. Check each logical joint against its physical channel, commanded pulse and measured output. Require zero unintended startup commands and zero observed pulses outside approved bounds. Resolve measurement uncertainty at boundaries before declaring a pass.
- With reviewed limits and supported hardware, compare externally observed angles and foot positions against commands and forward predictions. Repeat from both directions. Record backlash, load and repeatability separately.
- Observe persistence across restart after explicit save. Compare operation without a save. Verify error reporting with controlled adapter failures.
- Under representative load measure update intervals, maximum observed service time, jitter, stack and heap use, allocation activity and queue occupancy. Exercise the longest supported sequence and delayed service. Compare to approved budgets. Report sampling duration and unobserved quantities.

## 4. Functional acceptance

Use the integrated firmware and independently observed robot motion after applicable lower-level checks. Record surface, payload, supply conditions, initial pose, command history and synchronized traces or video. For each proposed capability repeat trials from the same initial conditions.

1. Check readiness, commanded reference poses, stop, cancellation and recovery against the reviewed behavior.
2. For each proposed gait exercise supported forward, reverse, lateral and turning commands. Measure displacement, heading, elapsed time, slip and stability. Check that unsupported commands report limitations.
3. Change speed and direction during walking. Compare observed transitions with command traces, phase continuity and approved motion limits. Record loss of support or intervention as a failed trial.
4. Report results by configuration and capability. Require every applicable invariant and agreed threshold to pass. Keep feedback stabilization outside initial acceptance.

## Numerical criteria still to establish

| Quantity | How to establish the threshold |
|---|---|
| Position and angular errors (mm, rad), reach classification tolerance | TBD from independent geometry fixtures, solver precision across host and target, repeated physical measurements and instrument uncertainty. Separate numerical error from mechanical error. |
| Per-joint limits, pulse error (µs), calibration repeatability (rad) | TBD from reviewed mechanical clearances, instrumented pulse capture and repeated bidirectional measurements for each installed joint. |
| Position and velocity changes at transitions, foot clearance and phase error | TBD from trajectory samples across update rates and synchronized observations of contact and slip. |
| Service interval, jitter, maximum work and stop latency | TBD from target traces under load, delayed updates and the reviewed hardware response requirements. |
| Flash, RAM, stack, allocations and queue capacity | TBD from baseline builds, runtime high-water measurements and the memory needed by dependent firmware. |
| Travel and heading error, speed, stability, trial length and repeat count | TBD from repeated characterization runs over the intended surfaces, loads and command ranges. |
