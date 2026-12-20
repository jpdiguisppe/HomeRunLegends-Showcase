# Engineering architecture

[← Back to showcase](../README.md)

Home Run Legends separates responsive client input and presentation from authoritative server gameplay. The actual project is organized into 27 server and 18 client Luau production scripts at the featured release. This is a conceptual view rather than a publication of the implementation or remote protocol.

```mermaid
flowchart TD
    P[Player] --> C[Client: input, camera, HUD]
    C -->|Input intent| S[Server: derby lifecycle and validation]
    S --> G[Pitch evaluation and ball flight]
    S --> M[Match coordination and field allocation]
    G --> R[Authoritative results and progression]
    M --> R
    R --> D[Persistent player profile]
    S -->|Game state| C
    R -->|Confirmed results| C
```

## Design decisions

| System | Responsibility | Engineering rationale |
|---|---|---|
| Client presentation | Input, reticle, timing cue, camera, feedback, local animation and audio | Responsive visuals and device adaptation without changing official outcomes. |
| Server gameplay | Pitch selection, swing evaluation, scoring, round lifecycle and reward settlement | Consistent outcomes across clients. |
| Multiplayer | Shared matchmaking and match state; isolated batting fields | Separate field presentation from common competitive rules. |
| Persistence | Career, equipment, objectives, records and other committed progression | Keep durable progress separate from temporary match state. |
| World building | Shared clubhouse and configurable ballparks instantiated during play | Reuse common field geometry while supporting distinct venue designs. |
| Release workflow | Detached builds and checks against the intended source | Prevent accidental changes to the owner's original place and existing durable profiles. |

## Cross-platform interaction

Desktop players aim with a mouse and use keyboard/mouse actions to swing. Phones use an independent aiming stick and explicit swing buttons. A responsive presentation layer adapts camera framing and controls to suitable viewports and orientations.

The game relies on the same underlying pitch timing model in both cases. The version 19 timing redesign changes only the mobile presentation, rather than altering scoring to compensate for a visual issue.

## Key engineering tradeoffs

- **Server authority vs. perceived responsiveness:** Render locally while keeping official results server-owned.
- **Progression vs. fair competition:** Retain a career progression path without advantaging upgrades in normalized Head-to-Head matches.
- **Procedural content vs. runtime cost:** Allocate individual fields as needed and exercise mixed modes, crowded clubhouse routing and cleanup.
- **Validation vs. real-world uncertainty:** Headless tests catch deterministic regressions, Studio rehearsals check engine behavior, and physical playtests catch issues simulations cannot establish alone.

See [illustrative presentation math](../examples/README.md), the [mobile timing case study](MOBILE_TIMING.md) and [validation](VALIDATION.md).
