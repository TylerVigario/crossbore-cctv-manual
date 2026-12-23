#import "../lib/functions.typ": photo, warning, tip

= Locating & Surface Marking <ch-locating>

Locating is finding pipes underground with a locator and marking their path on the ground. This is usually the first equipment skill you learn as a helper.

Mark pipes before construction starts. These marks show boring crews where the sewer is so they don't drill into it. Marks last for 3 months.

== When Marking is Required

#table(
  columns: (auto, auto),
  table.header([*Job Type*], [*Marking Required*]),
  [Pre-construction], [Yes - mark all inspected segments],
  [Post-construction], [No],
  [Lateral locate only], [Yes - marking only (no video)],
)

== Locator Equipment

Marking takes two people. The operator runs the camera and sonde. The helper uses the locator receiver. Work together. Communicate every step.

*Sonde (transmitter):* Built into the camera head. Emits a radio signal that can be detected from the surface. The sonde is battery-powered and draws power continuously when on.

*Locator receiver:* Handheld device carried by the helper. Detects the sonde signal and calculates position and depth based on signal strength and field geometry.

#photo[Locator receiver display showing signal strength and depth]

=== Sonde Frequencies

Set your locator to match the sonde's transmission frequency:

#table(
  columns: (auto, 1fr),
  table.header([*Frequency*], [*Equipment*]),
  [512 Hz], [Vivax push cameras (default), Aries crawlers],
  [640 Hz], [Vivax push cameras (alternate)],
  [33 kHz], [IBAK crawlers],
)

To change frequency, press the *f* key on the locator to cycle through available frequencies.

The Type-MX mini reel sonde supports multiple frequencies (512 Hz, 640 Hz, and high frequency options). Press the sonde button on the control module to cycle through frequencies - the button glows green when active.

#tip[Lower frequencies (512 Hz) travel farther and work better for deep pipes. Higher frequencies (33 kHz, 83 kHz) provide more precision for pinpointing but have shorter range.]

== Locator Operation

=== Finding the Signal Peak

+ Verify sonde is active - check locator shows signal when camera is on screen
+ Walk to approximate location using footage reading to estimate surface position
+ Walk in a *plus/cross pattern* (not circles), watching signal strength
+ Maximum reading = directly over sonde
+ *Hold the locator vertical and stationary* - keep at 90° to ground when taking readings
+ Confirm by rotating locator 90° - signal should stay at peak if centered

#tip[The sonde radiates three peaks - one large peak directly above, flanked by two smaller peaks. Center on the strongest one.]

=== Getting Accurate Depth

Depth readings are estimates. They are not exact.

- Only measure depth when perfectly centered over the signal peak
- Wait for the reading to stabilize (2-3 seconds)
- Never measure near pipe bends, tees, or where cables converge - readings will be skewed
- Avoid locating near the cable drum - proximity causes depth errors

#warning[Depth is measured to the *center* of the pipe, not the top. For a 12-inch pipe at 5 feet depth, the top of the pipe is at 4.5 feet.]

*Expected accuracy:* Under good conditions with undistorted signal, expect ±5-10%. A reading of 5 feet could mean 4.5 to 5.5 feet actual depth. Interference degrades accuracy quickly.

*Verifying depth readings:*

+ Take a depth reading with the locator on the ground
+ Raise the locator approximately 1 foot off the ground
+ Take another reading - it should increase by approximately 1 foot
+ If the readings don't track (e.g., both show 5 feet), the signal is distorted and the depth is unreliable

=== Recognizing Signal vs. Interference

A real sonde signal is:

- *Strong and steady* - should not fluctuate while you stand still
- *Directional* - gets stronger as you approach, weaker as you move away
- *Consistent* - follows predictable behavior

#warning[If the signal fluctuates while you are standing still, it is interference - not the sonde. Move to a different position and try again.]

*Common interference sources:*

- Power transformers, streetlights, buried utilities
- Rebar in concrete (reflects and distorts signals)
- Metal structures (crash barriers, fences, guardrails)
- Overhead power lines

*Dealing with interference:*

- Move to a different position along the pipe
- Use the locator's filtering modes if available
- Note "reduced confidence" in your log when interference is unavoidable

=== Troubleshooting

#table(
  columns: (auto, auto, 1fr),
  table.header([*Issue*], [*Cause*], [*Solution*]),
  [Weak or no signal], [Sonde too deep, interference, dead battery], [Move closer, check for metal, verify sonde is on],
  [Erratic readings], [Interference from utilities, rebar], [Note in log, mark with reduced confidence],
  [Signal "jumps"], [Multiple reflections, nearby metal], [Slow down, verify each mark],
  [Can't get depth], [Too deep, interference], [Note "depth unreadable" in log],
  [Ghost signals], [Nearby utilities, reflections], [Use filtering mode, verify with lift test],
)

*Locator not working:*

+ *Check batteries* - dead batteries are the most common cause
+ *Verify sonde is on* - confirm the camera's sonde is powered and set to correct frequency
+ *Check for interference* - move to a different location

If it still doesn't work, run the locator's *Self-Test* (in user menu) away from interference sources. If it fails repeatedly, contact PM for repair.

*Walk-wheel fallback:* If the locator fails and can't be repaired same-day, you can complete straight mainline segments using the measuring wheel. Measure footage from the starting manhole to determine camera position. Report the issue to PM for replacement.

#tip[Turn the sonde off when not actively locating. It draws power continuously when on.]

== Marking Procedure

+ Operator deploys camera with active sonde
+ Helper walks the surface with locator receiver
+ Helper locates signal peak (directly above sonde)
+ Helper marks the surface and calls out position
+ Operator advances camera 5-10 feet
+ Repeat until segment is complete

*Communication is critical.* The helper and operator must stay coordinated - the helper marks where the sonde IS, not where it's going.

== Mark Patterns

Marks alternate: *dot → traverse → dot → traverse*, every 5-10 feet.

=== Mainline Marking (Access Point to Access Point)

- Start at manhole with traverse attached to access point
- Alternate dot/traverse along the pipe
- Label each traverse with *SS* (sanitary sewer) or *SD* (storm drain)
- End at next manhole with traverse attached

#photo[Mainline marking example showing MH with traverse, alternating dots/traverses with SS labels]

=== Lateral Marking (Tap to Foundation)

- Start at tap (*T* symbol replaces normal mark in sequence)
- Alternate dot/traverse along the pipe
- Label each traverse with *SL* (sewer lateral)
- Past the sidewalk, use dots only (no traverses on private property)
- End with a dot at the foundation - no special symbol

#photo[Lateral marking example showing T at tap, alternating dots/traverses with SL labels, dots only past sidewalk]

== Mark Symbols

#table(
  columns: (auto, 1fr),
  table.header([*Symbol*], [*Meaning*]),
  [↔], [Traverse (perpendicular to pipe) - label with SS/SD/SL],
  [•], [Dot (no label)],
  [T], [Tap or branch connection],
  [X], [Unpassable obstruction (after exhausting all options)],
  [○ (small)], [Buried cleanout (mark for potential future excavation)],
  [○ (large)], [Buried manhole (observed by operator)],
)

== Mark Requirements

#table(
  columns: (auto, 1fr),
  table.header([*Requirement*], [*Standard*]),
  [Color], [Pink (temporary marking - not the infrastructure owner)],
  [Spacing], [Every 5-10 feet],
  [Labels], [SS, SD, or SL on traverses only],
  [Depth], [Only when requested (at bore intersections or every mark)],
)

#tip[Infrastructure owners mark in standard colors (green for sewer). Use pink for temporary/survey markings — you are identifying infrastructure for the boring crew, not claiming ownership.]

== Whiskers and Stakes

Paint marks on dirt, grass, or broken asphalt won't last 3 months. Use pink whiskers with ~4" nails to ensure marks survive until boring begins.

*When to use whiskers:*

- Dirt or grass surfaces
- Broken or deteriorated asphalt
- Areas with heavy foot traffic
- Any surface where paint won't adhere or last

== Depth Marking

When depth is requested (common at bore path intersections):

+ Center the locator directly over the sonde signal
+ Wait for depth reading to stabilize
+ Mark the depth in feet and inches (e.g., "4'2"")
+ Note any factors affecting accuracy in your log

== Additional Notes

- Corner addresses may connect to a different street - verify before marking
- Document any accuracy limitations (depth, interference)
- An `X` means you exhausted ALL options (smaller cameras, skids, both directions) - it marks where the other-side inspection must reach
- Your marks guide the boring crew - accuracy prevents cross bores
