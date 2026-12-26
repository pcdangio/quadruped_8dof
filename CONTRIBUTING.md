# Contributing to Quadruped8DOF

## 1. Before making changes

1. Read `README.md`, `project/PROJECT_SPEC.md`, `project/STATUS.md`, and `project/CODING_STYLE.md`.
2. Check the current Git status and inspect existing code before editing.
3. Consult the [test plan](project/TEST_PLAN.md), [decision index](project/decisions/README.md) and [reference inventory](project/REFERENCE_INVENTORY.md) for relevant criteria, rationale and evidence.
4. Identify and state the smallest coherent scope that completes the agreed milestone.

Treat the tracked project documents as authoritative. Apply established requirements without asking for reconfirmation. Decide routine internal details, test fixtures and documentation edits independently within the approved scope. Complete the implementation, applicable tests, formatting and documentation together.

Escalate new decisions or changes affecting public APIs, architecture or repository boundaries, coordinate conventions, safety, hardware compatibility or kinematic assumptions. Include all open review items in section 12 of the specification. Explain the evidence, alternatives, consequences and recommendation. Await a decision on the affected work while continuing independent tasks. Never invent physical measurements or infer hardware behavior from code or a successful build.

## 2. Development environment

The project uses:

- Arduino CLI for Arduino library/example compilation.
- VS Code as the primary editor.
- ClangFormat with the repository `.clang-format`.
- EditorConfig with the repository `.editorconfig`.
- Native host-side tests for hardware-independent components.

PlatformIO is not part of the project toolchain.

The exact supported Arduino architectures and native test framework will be recorded once they have been verified and selected.

## 3. Build and test expectations

For an Arduino example, use the local library checkout explicitly:

```bash
arduino-cli compile \
    --fqbn "$BOARD_FQBN" \
    --library . \
    examples/ExampleName
```

Replace `BOARD_FQBN` and `ExampleName` with verified values. Do not guess the target board identifier.

Run relevant native tests for portable mathematics and control logic. Record exact commands and results. Do not report unrun tests as passing.

## 4. Code and documentation

- Follow `project/CODING_STYLE.md`.
- Run ClangFormat on changed C++ files.
- Add Doxygen documentation for public API changes.
- Update examples when public usage changes.
- Update `project/PROJECT_SPEC.md` when an agreed requirement or architectural decision changes.
- Update `project/STATUS.md` at milestone boundaries with verified results.
- Record significant architecture decisions using the [ADR format](project/decisions/README.md). Update its index, the specification and affected tests together.

## 5. Branches, commits and pull requests

### Branches and commits

Use `feature/<component>/<description>` for component work or `feature/<description>` for broader changes. Use lowercase names and underscores between words. Target `develop` for integration or the parent feature branch for dependent work.

Group related changes into coherent commits. Write each subject as `<component>: <description>` with a lowercase, concise description. Choose the dominant component when a commit spans several. Use `package` for repository configuration, metadata and tooling, and `project` for documents under `project/`.

An example commit subject is `package: add pull request template`

### Pull request format

Use the exact branch names in the title `merge <source_branch> into <target_branch>`. For example, `merge feature/repo_init into develop`. Leave the PR number out of the title.

Follow `.github/pull_request_template.md` for every PR. Use level-two Markdown headings in the following order. Include the first three sections even for a single change.

1. **Summary** — Use concise bullets to explain the purpose and high-level outcome. Aim for two to five bullets.
2. **Changes** — Group specific changes by component, even for a single component. Use a top-level bullet per component and nested bullets beginning with lowercase past-tense verbs. Format component names, paths and technical identifiers as inline code. Describe the resulting changes without repeating the commit log.
3. **Verification** — List checks actually run and their results. Identify relevant skipped or blocked checks and explain why. Distinguish native tests, Arduino builds with target FQBN, hardware observations and documentation checks.
4. **Breaking Changes** — Include only for compatibility impacts. Identify affected users, changed behavior or requirements, and migration steps.
5. **Notes** — Include only for additional reviewer context such as known limitations, dependencies, resource impacts or deferred work.

### Review and merge

The repository owner reviews, approves and merges PRs on GitHub. Codex may prepare and submit authorized PRs and must leave approval and merging to the owner. Use the merge commit subject `merge <source_branch> into <target_branch> (PR<number>)`, for example `merge feature/repo_init into develop (PR1)`.

Keep generated Doxygen output, build artifacts, IDE caches, credentials, and machine-specific paths out of commits.

Do not make releases or change repository settings without project-owner approval.

## 6. Milestones and verification

Work on one agreed milestone at a time. Report results and the proposed next task before advancing. Flag missing or conflicting documents before making design decisions.

1. Audit the toolchain and reproduce the baseline firmware build.
2. Create a minimal Arduino library and compile a small example.
3. Establish portable core types and coordinate conventions.
4. Define servo output and calibration.
5. Validate measured geometry and forward and constrained inverse kinematics.
6. Validate trajectories, open-loop gait transitions, and speed control.
7. Add motion sequencing and assess whether bounded program execution is justified.
8. Review documentation, supported architectures, and Arduino Library Manager readiness.

Add or update tests with each behavior change. Keep native and Arduino compile tests in `tests/`. Compile relevant examples and dependent robot sketches using Arduino CLI. Record tool and core versions, the exact FQBN, commands, outcomes, and any skipped checks. Keep hardware validation separate from compilation.

Keep handwritten technical documentation in `project/` or the relevant root document. Run `doxygen Doxyfile` from the root. Keep local reference material outside its inputs. Add `src` to its inputs when creating the library skeleton. Keep generated `doc/html/` out of commits. Before release, run Arduino Lint for Library Manager submission, verify name availability, replace the maintainer placeholder, and check metadata against the tested release.

Review the full diff and untracked files for unintended changes and robot-specific assumptions. Preserve existing ignore rules, local references, instructions, and user configuration. Never publish credentials or personal paths. Obtain explicit authorization before committing or pushing on the owner's behalf.
