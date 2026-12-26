# Quadruped8DOF

Quadruped8DOF is a standalone Arduino library in development for four-legged robots with eight hobby servos. Each leg has a proximal yaw joint and a distal knee pitch joint.

**Project status** — The repository contains the engineering specification and development configuration. There is no usable library, public header, or example sketch yet. See the [verified development status](project/STATUS.md).

## Design goals

The first goal is smooth open-loop walking. The library will use configurable geometry to determine which foot positions each two-joint leg can reach, then map joint targets to calibrated servo commands. Hardware-independent calculations will be tested on a desktop.

The ESP8266-based ACEBOTT QD020 is the first planned validation target. Board support remains unverified. Other robots with the same joint layout should be able to supply their own dimensions, joint orientations, calibration, and hardware adapters.

Robot firmware owns pin assignments, networking, and device-specific settings. The graphical programming application lives in a separate project.

## Project documents

- [Requirements and architecture](project/PROJECT_SPEC.md)
- [Coding conventions](project/CODING_STYLE.md)
- [Engineering reference inventory](project/REFERENCE_INVENTORY.md)
- [Verification and acceptance plan](project/TEST_PLAN.md)
- [Architecture decisions](project/decisions/README.md)
- [Contributing](CONTRIBUTING.md)
- [MIT license](https://github.com/pcdangio/quadruped_8dof/blob/HEAD/LICENSE)
