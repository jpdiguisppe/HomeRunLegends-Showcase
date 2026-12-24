# Home Run Legends ⚾ (Portfolio Repository)

![Home Run Legends promotional artwork — Become a Home Run Legend](media/hero.jpg)

**An original Roblox baseball game built around skillful batting, career progression and two-player competition.** This portfolio showcase documents the game, architecture, mobile design and release engineering behind a real published experience.

[**Play on Roblox**](https://www.roblox.com/games/131966604198240/Home-Run-Legends) · [Engineering overview](docs/ARCHITECTURE.md) · [Mobile timing case study](docs/MOBILE_TIMING.md) · [Validation](docs/VALIDATION.md) · [Development milestones](docs/MILESTONES.md)

| Project | Platform | Language | Featured release |
|---|---|---|---|
| Personal game development project | Roblox Studio (desktop + mobile) | Luau · Python | v1.0.2 / Roblox version 19 · Dec 14, 2026 |

## The game

Aim, time a swing, and earn the next upgrade. Each derby gives a hitter ten pitches; batting rewards accuracy and timing rather than a simple click.

- **Solo Play:** Practice batting, earn Coins and improve personal records.
- **Pennant Series:** Complete progressively more challenging batting objectives.
- **Head-to-Head:** Two players compete on identical pitch sets with equalized attributes.
- **Career progression:** Unlock eight functional bats, five original ballparks and 100 career levels; complete rotating daily and weekly objectives.

![Actual gameplay from the batting camera at Coastal Park](media/coastal-park.jpg)

*Studio gameplay capture. The hero and ballpark graphics are promotional artwork.*

## Gameplay and interface

<table>
<tr>
<td width="50%"><img src="media/clubhouse.jpg" alt="Expanded clubhouse with labeled stations"><br><strong>Clubhouse</strong> — practice, competition, equipment and progression in one shared hub.</td>
<td width="50%"><img src="media/mobile-landscape.jpg" alt="Landscape phone batting interface"><br><strong>Mobile batting</strong> — thumb-stick targeting, visual timing corners and explicit Contact/Power buttons.</td>
</tr>
<tr>
<td><img src="media/duel.jpg" alt="Head-to-head mode promotional artwork"><br><strong>Competitive play</strong> — normalized attributes and independently resolved outcomes.</td>
<td><img src="media/ballparks.jpg" alt="Five original ballparks"><br><strong>Five ballparks</strong> — visually distinct locations unlocked through career progress.</td>
</tr>
</table>

[Watch the clubhouse-to-field walkthrough (MP4)](media/clubhouse-to-field.mp4) — brief historical Studio capture, muted for the showcase.

[Portrait mobile screenshot](media/mobile-portrait.jpg) · [Portrait gameplay comparison (MP4)](media/pitch-portrait.mp4) · [Landscape gameplay comparison (MP4)](media/pitch-landscape.mp4)

## Engineering highlights

| Area | Approach |
|---|---|
| Multiplayer architecture | Server-authoritative gameplay, per-player batting fields, shared match state, and explicit cleanup. |
| Client experience | Responsive HUD, mobile touch and desktop input, local animation and camera logic. |
| Persistence | Durable profile data with serialized progression updates and schema-compatible recovery. |
| Testing | Deterministic Luau regression checks, Python tooling, controlled Studio multiplayer and device simulations. |
| Release workflow | Detached release builds, source-to-export comparisons, and post-publication source verification. |

See the [architecture overview](docs/ARCHITECTURE.md) for the system design and [illustrative Luau examples](examples/README.md) for small presentation-math patterns. Full production source, commerce internals and operational artifacts remain private.

## Featured technical case study: smooth mobile timing

Early playtesting uncovered a visual discrepancy on mobile: small changes in UI size could appear as jumps, or make the cue look closed before the actual contact instant. Instead of changing the batting mechanics, the release isolated the issue to presentation and compared three renderers using real Studio frames.

The final solution uses four antialiased Roblox `Path2D` corners driven by the existing pitch clock. It preserves desktop behavior and server-side scoring.

| XR landscape controlled comparison | Earlier blended renderer (v18) | Final vector renderer (v19) |
|---|---:|---:|
| Maximum observed edge step | 0.574 UI px | **0.101 UI px** |
| Step variability (standard deviation) | 0.149 | **0.012** |

[Watch the side-by-side timing comparison (MP4)](media/timing-comparison.mp4) · [Read the investigation](docs/MOBILE_TIMING.md)

Across six simulated iPhone layouts, all 576 measured gold-edge transitions moved inward, with no premature closure. A subsequent physical iPhone playtest confirmed the improvement was satisfactory. These were controlled rendering measurements, not live-device frame-rate benchmarks.

## Release validation

| Recorded release evidence | Result |
|---|---:|
| Production Luau scripts compiled | 45 / 45 |
| Automated regression assertions | 1,835,267 passed |
| iPhone simulator configurations | 6 passed |
| Published source readback | 45 / 45 matched |

Additional clubhouse validation exercised all eight station routes, all 28 station-pair separation checks and a six-client crowded multiplayer rehearsal. Results are recorded from the December 2026 release process, not newly run by this showcase.

[Full validation summary and limitations](docs/VALIDATION.md)

## Technology stack

- **Luau** — modular client/server gameplay and presentation.
- **Roblox Studio and engine APIs** — multiplayer, rendering, input, procedural environment construction and persistent player data.
- **Python** — test orchestration, release validation and rendered-frame measurements.
- **Git / GitHub** — version control, documented release checkpoints and reproducible review.

## Development approach

This is an owner-directed, AI-assisted personal software project. Development emphasizes hands-on playtesting, incremental design, measurable regression checks, separating presentation from authoritative gameplay and protecting existing player progress. See the [milestone history](docs/MILESTONES.md).

The Roblox experience was verified public for eligible 16+ players with a Minimal rating at the featured release. Roblox account and regional eligibility may affect access.

**Portfolio repository only.** This repository contains selected documentation, game media and illustrative examples; it is not a downloadable production game or an open-source distribution.
