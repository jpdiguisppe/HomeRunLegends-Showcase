# Validation and release engineering

[← Back to showcase](../README.md)

The featured release, v1.0.2 / Roblox version 19, was published on December 14, 2026. The following metrics are historical release evidence, not assertions run in this public repository.

| Check | Recorded result |
|---|---|
| Production Luau compilation | 45 / 45 |
| Automated regression assertions | 1,835,267 passed |
| Studio desktop and iPhone layouts | Desktop plus iPhone 7, XR and 16 Pro Max in portrait and landscape |
| Rendered timing-corner transitions | All 576 moved inward, zero premature closures observed |
| Published source verification | 45 / 45 matched the intended Git source |

## Retained clubhouse validation from version 18

- All eight walking routes passed clearance checks.
- All 28 station pairs passed disjoint prompt checks.
- Six networked Studio clients and six additional simulated visitors exercised crowded movement, menu entry, mixed play, respawn and cleanup.
- The six phone layouts passed crowded walkthrough tests.

## Verification strategy

- **Headless tests:** Compile real Luau modules, exercise deterministic gameplay, lifecycle, economy, profile and presentation scenarios with API doubles.
- **Studio checks:** Validate native rendering, touch controls, actual movement, networking and isolated persistence rehearsals.
- **Rendered measurement:** Analyze captured frames for visible position changes, closure and brightness rather than relying on UI property values alone.
- **Release integrity:** Build a detached candidate, verify its embedded production sources and compare freshly retrieved published scripts to the intended source checkpoint.

## What these results do not establish

The assertion count is not a count of independent players or individual test cases. Studio emulation is not a substitute for real mobile frame-rate, network, and accessibility testing. The owner confirmed the mobile timing improvement felt right on a physical phone; more independent playtests remain valuable. These results do not imply player retention, commercial success or performance on every hardware configuration.

Only public-facing summaries are included here. Private production tests, account data, commercial controls and release/recovery artifacts are intentionally excluded.
