# Coding Style — Quadruped8DOF

## 1. Intent

This document defines the coding, formatting, source organization, and documentation conventions for the Quadruped8DOF library.

The style is based on the conventions used in `pcdangio/rdk-core`, with selected public API naming conventions adapted to feel natural to Arduino library users.

The machine-readable formatting rules live in the repository-root `.editorconfig` and `.clang-format`. This document defines the rules those tools cannot enforce and explains the intended organization.

## 2. Naming conventions

| Element | Convention | Example |
|---|---|---|
| Public classes | PascalCase | `Quadruped8DOF` |
| Public structs | PascalCase | `RobotConfig` |
| Public enum types | PascalCase | `GaitType` |
| Public enum values | UPPER_SNAKE_CASE | `GaitType::TROT` |
| Public methods/functions | camelCase | `setVelocity()` |
| Public struct fields | snake_case | `body_length_mm` |
| Template parameters | snake_case | `value_type` |
| Protected helpers and private implementation methods | snake_case | `update_gait()` |
| Private data members | `m_` + snake_case | `m_forward_velocity` |
| Local variables | snake_case | `forward_velocity` |
| Parameters | snake_case | `yaw_rate` |
| Namespaces | snake_case | `quadruped_8dof` |
| Internal filenames | snake_case | `robot_config.hpp` |
| Macros | UPPER_SNAKE_CASE | `QUADRUPED_8DOF_MAX_LEGS` |
| Compile-time constants | UPPER_SNAKE_CASE | `MAX_SERVO_PULSE_US` |

Examples illustrate spelling only. Public types and operations follow Arduino conventions. Use snake_case for internal types and helpers. Keep typed constants scoped and uppercase by project convention. Prefer typed constants over macros.

Use descriptive names and avoid unexplained abbreviations. Keep public names consistent with common Arduino expectations, but do not let public naming conventions dictate the style of internal implementation code.

## 3. Formatting

- Four spaces per indentation level.
- Never insert literal tab characters in C++ source.
- Use LF line endings and UTF-8.
- Use Allman brace style: opening braces on their own line.
- Use one statement per line.
- Prefer readable wrapping over excessively long lines; the default formatter column limit is 120.
- Do not reformat unrelated code during a focused change.
- Run ClangFormat on every newly created or modified C++ source/header file.

### Layout and RDK conventions

RDK uses attached namespace braces, type-aligned pointers and references, and compact control statements such as `if(condition)`. The supplied Quadruped8DOF formatter intentionally differs in these areas. Use the following local conventions.

- Put namespace braces on separate lines. Leave the contents unindented and retain formatter-generated closing namespace comments.
- Align access specifiers with the class declaration. Indent members four spaces. Align case labels with the switch.
- Write `const float *data` and `const RobotConfig &config`. Declare one variable per declaration.
- Write `if (condition)`, `while (active)`, and `update()`. Use braces and multi-line bodies even for short functions and branches.
- Use four spaces for continuation indentation. Let the formatter wrap constructor initializer lists, arguments, and parameters. List initializers in member declaration order.
- Follow RDK's explicit qualification in member implementations, for example `Quadruped8DOF::m_forward_velocity`. Avoid namespace-wide using directives in headers.
- Use scoped enums with documented uppercase values. Choose an explicit underlying type when representation matters.

The `.clang-format` file is authoritative for formatting choices supported by ClangFormat. If this document and the formatter disagree, propose a correction rather than silently ignoring one.

## 4. Files and headers

### Shell scripts

Comment each major operation so readers can follow the script by scanning the comments. Explain why a step is needed when its purpose is unclear. Skip line-by-line narration.

### C++ files and headers

- Use lowercase snake_case filenames for internal library code.
- Prefer `.hpp` for C++ headers and `.cpp` for implementation.
- Use the conventional Arduino public entry header `Quadruped8DOF.h`. Internal headers should use snake_case filenames.
- Use project-prefixed include guards derived from relative paths, such as `QUADRUPED_8DOF_ROBOT_CONFIG_HPP`. Avoid reserved double underscores.
- Close include guards with a plain `#endif` without a trailing comment.
- Keep public headers self-contained and minimize dependencies.
- Include the corresponding header first in implementation files.
- Group includes with short comments, following the style of `rdk-core`, for example `// std`, `// Arduino`, `// external`, `// quadruped_8dof`, and `// gtest`.
- Preserve include ordering intentionally; automatic include sorting is disabled.

## 5. Class and function organization

Use uppercase section comments where they improve navigation:

```cpp
class Quadruped8DOF
{
public:
    // CONSTRUCTORS

    // MODIFIERS

    // ACCESS

    // PROPERTIES

private:
    // MOTION

    float m_forward_velocity;

    void update_gait();
};
```

Keep public APIs small and group related operations. Prefer `const` correctness, explicit types, and fixed-size structures where practical. Avoid global mutable state, unnecessary inheritance, and speculative abstractions.

## 6. Doxygen documentation

Use Doxygen triple-slash comments and backslash commands, matching `rdk-core`. Do not use Javadoc-style `@brief` commands.

Example:

```cpp
/// \file geometry/robot_config.hpp
/// \brief Defines the configuration types for a quadruped robot.

/// \brief Describes the physical geometry and joint layout of a robot.
struct RobotConfig
{
    /// \brief Distance between the front and rear shoulder joint locations.
    float body_length_mm;
};

/// \brief Describes whether a target is reachable.
enum class Reachability
{
    REACHABLE,  ///< Target lies within the configured workspace.
    UNREACHABLE ///< Target lies outside the configured workspace.
};
```

For public functions, document parameters and return values:

```cpp
/// \brief Sets the commanded body velocity.
///
/// \param[in] forward_velocity Forward velocity in millimeters per second.
/// \param[in] lateral_velocity Lateral velocity in millimeters per second.
/// \param[in] yaw_rate Yaw rate in radians per second.
/// \return TRUE if the command was accepted; otherwise FALSE.
bool setVelocity(float forward_velocity, float lateral_velocity, float yaw_rate);
```

Requirements:

- Use include-relative paths in `\file`. Add `\file` and `\brief` documentation to public headers.
- Document every public class, struct, field, enum, enumerator, function, and method.
- Use `///<` for short trailing enum descriptions. Explain private member invariants and non-obvious ownership in place.
- Use `\param[in]`, `\param[out]`, and `\param[in,out]` to document parameter direction.
- Use `\return` for non-void functions.
- Use `\tparam` for documented template parameters.
- Use `\note`, `\warning`, and `\see` when useful.
- Document units, coordinate frames, valid ranges, ownership/lifetime, timing, side effects, and failure behavior.
- Keep comments synchronized with implementation.
- Use ordinary `//` comments for implementation details and uppercase section labels.

## 7. Embedded C++ practices

- Avoid dynamic allocation in time-critical paths.
- Prefer bounded/fixed-size containers where practical.
- Avoid blocking calls and long delays in library code.
- Avoid hidden work in constructors; use explicit initialization where appropriate.
- Make ownership and object lifetimes clear.
- Avoid exceptions and RTTI unless a documented target/toolchain requirement justifies them.
- Avoid unnecessary templates or abstraction layers that increase flash/RAM cost.
- Validate externally supplied values at public API boundaries.
- Keep platform-specific headers out of portable core headers.

## 8. Tests

- Use descriptive test suite and case names.
- Name test files with lowercase snake_case.
- Organize tests by component and behavior.
- Cover nominal behavior, boundaries, invalid input, and failure paths.
- Add regression tests for defects.
- Group related cases under descriptive headings such as `// TESTS: MODIFIERS`.
- Do not introduce a test framework or dependency without reviewing its license, footprint, setup cost, and alternatives.

## 9. Review checklist

Before considering a change complete, verify:

- Naming follows this document.
- Formatting has been applied to changed C++ files.
- Public API documentation is complete.
- Units and coordinate frames are explicit.
- No robot-specific assumptions leaked into generic code.
- No blocking or unbounded behavior was introduced into control paths.
- Relevant tests and Arduino builds were run and their results recorded.
