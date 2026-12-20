# Case study: mobile timing cue refinement

[← Back to showcase](../README.md)

## Problem

A playtester found the mobile timing cue appeared to close early. A first correction prevented early closure but created visible size steps. A subsequent opacity-blending approach interpolated average visual position yet still showed jumping edges and changes in brightness.

Desktop timing was already satisfactory, so the project treated this as a mobile rendering issue rather than rewriting contact mechanics.

## Approach

1. Compare rendered frames at matching pitch speed rather than relying solely on numerical UI properties.
2. Inspect the visible edge position and brightness across a range of simulated phone resolutions.
3. Replace intermediate pixel blending with native antialiased vector corners moving within a fixed canvas.
4. Keep the same pitch clock, contact instant, input model and authoritative scoring.
5. Validate the resulting animation on multiple portrait and landscape layouts, then request a physical-phone playtest.

## Results

| XR landscape comparison (controlled Studio sweep) | Largest visible edge travel | Step SD |
|---|---:|---:|
| Original renderer | 0.500 UI px | 0.186 |
| Version 18 | 0.574 UI px | 0.149 |
| Version 19 | **0.101 UI px** | **0.012** |

576 measured transitions moved inward across six simulated phone layouts. The final gold and teal centers matched in every layout, with zero observed premature closures. The owner's subsequent iPhone playtest was positive.

### Video demonstrations

- [Controlled timing-corner comparison (MP4)](../media/timing-comparison.mp4)
- [Portrait in-play comparison (MP4)](../media/pitch-portrait.mp4)
- [Landscape in-play comparison (MP4)](../media/pitch-landscape.mp4)

The three renderers appear left to right: original, blended version 18, and direct vector paths in version 19. The controlled comparisons replay captured Studio poses; in-play files use UI-inclusive screenshot samples. Neither format establishes physical-device frame pacing or actual network latency.

<table>
<tr>
<td width="28%"><img src="../media/mobile-portrait.jpg" alt="Portrait mobile batting controls"></td>
<td width="72%"><img src="../media/mobile-landscape.jpg" alt="Landscape mobile batting controls"></td>
</tr>
</table>

*Studio captures of mobile controls from the v1.0.2 interface work.*

## Takeaway

A passing state or property test does not guarantee perceptually smooth motion. Inspecting actual rendered output and validating against human feedback exposed an issue that numerical checks alone had missed.
