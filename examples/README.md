# Illustrative Luau examples

[← Back to showcase](../README.md)

These narrow, self-contained presentation-math examples illustrate patterns used in the project's client-side design. They are deliberately simplified and parameterized; they are **not** the live production modules, timing configuration, scoring logic or network protocol.

- [presentation_math.luau](presentation_math.luau) — smooth interpolation, frame-rate-independent damping and bounded visual progress.
- [presentation_math.spec.luau](presentation_math.spec.luau) — example invariants for endpoints, monotonic motion and different frame intervals.

The smoothstep example reflects a common interpolation pattern used in the game's camera module. Damping and normalized visual progress are generic adaptations of client presentation principles. All three are pure math and independent of Roblox services, making them easy to exercise using the official Luau CLI.

From the repository root:

```sh
luau examples/presentation_math.spec.luau
```

These standalone examples are distinct from the private release verification suite.
