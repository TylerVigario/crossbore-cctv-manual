#import "../lib/functions.typ": photo, checkbox, warning, tip

= Crawler Procedures <ch-crawler-proc>

This chapter covers universal procedures for crawler-based mainline inspection. These principles apply to all crawler systems.

For equipment-specific details (setup, wheels, cameras, maintenance), see @ch-aries or @ch-ibak. For cross bore identification, pipe conditions, and result codes, see @ch-jobs.

== Quick Reference

#table(
  columns: (auto, 1fr),
  table.header([*Rule*], [*Value*]),
  [Maximum travel speed], [30 ft/min (NASSCO)],
  [Reverse without pulling cable], [6 inches max],
  [Flow visibility], [Must see over water level],
  [Direction of travel], [Upstream (against flow)],
)

== Inspection Principles

- *Move slowly* - NASSCO maximum is 30 ft/min. Rushing causes you to miss defects.
- *Keep the lens clean and centered*. If you can't see clearly, stop and clean it.
- *Stop at every connection and defect*. Record what you see before you move on.
- *Watch the footage counter*. Write down the footage for every observation.
- *Inspect the whole segment*. If you skip part, you might miss a cross bore.

== Pre-Deployment

Before you put the crawler in the pipe:

- Check the pipe. Look into the manhole and estimate the size and condition.
- Watch for special situations. Drop connects and trunk lines need different steps. See the Advanced Procedures section.
- Make sure the cable is protected at the manhole edge. Use a roller or padding.
- Pick the right wheels for the pipe size. See @ch-aries or @ch-ibak if you need help.
- Get your paperwork ready. Have your log set to record what you find.
- Check with your helper. Make sure the locator is ready and you can talk clearly.

== Direction of Travel

*Always inspect going upstream* (against the flow) unless one of these applies:

- You're doing a reversal to complete a segment you couldn't finish going upstream
- It's a storm drain system (typically no lateral connections outside manholes)

Why go upstream? Taps point downstream. Going upstream lets you see and enter laterals at the right angle.

== Deployment Sequence

+ Position at downstream manhole (you'll be traveling upstream)
+ Test atmosphere with gas meter before entry
+ Lower crawler into manhole
+ Verify camera image and lighting
+ Zero the footage counter
+ Record starting point in log (e.g., "MH 3 → MH 2")
+ Begin upstream travel at steady pace (max 30 ft/min)

== During the Inspection

As you travel upstream:

- Maintain consistent speed - don't rush through "boring" sections
- Keep the camera centered in the pipe
- Watch for taps (lateral connections) on both sides of the pipe
- Note pipe condition changes, joint conditions, and any defects
- Call out observations to your helper for logging

#tip[As long as you can see over the water, you can work. If the water level prevents visibility, you cannot complete an effective inspection.]

*Watch for cross bores* - see @ch-jobs for identification and response procedures.

== Documenting Taps

At each tap (lateral connection), stop and document thoroughly. This is the core of cross bore inspection - every tap must be examined and recorded.

+ Stop the crawler centered on the tap
+ Pan the camera to show the tap clearly
+ Record the following:
  - Address (confirmed by helper with locator)
  - Lateral ID (L1, L2, L3... numbered in order encountered)
  - Footage location
  - Clock position (9 o'clock, 10 o'clock, etc.)
  - Tap condition and size

#photo[Crawler camera view showing lateral tap at 9 o'clock position]

== Completing the Run

- Continue to upstream manhole
- Record total distance traveled
- Note overall pipe condition
- Mark result in log (see @ch-jobs for result codes)

== Cable Protection

The cable is your lifeline to the crawler. Damage it and you lose the equipment - or worse, strand it in the pipe.

=== Edge Protection

Manhole lips and broken concrete can cut or abrade cable jackets:

- Use edge rollers or padding at manhole openings
- Route cable around sharp edges, not over them
- Watch for metal edges, broken concrete, and rough surfaces
- Inspect cable for damage during retrieval

#photo[Edge roller protecting cable at manhole lip]

=== Slack Management

- Maintain appropriate tension - not too loose, not too tight
- Retrieve slack as you pull back to prevent tangles
- Never let the crawler run over its own cable
- Keep cable clear of foot traffic and vehicle paths

=== The 6-Inch Rule

#warning[Do not reverse the crawler more than 6 inches without pulling cable. Backing up without cable retrieval causes the crawler to run over its own cable.]

Some systems (IBAK, newer Aries) have auto-retrieval that coordinates cable pull-back with crawler reverse. Even with auto-retrieval, understand this principle - the feature can be toggled off or may malfunction.

#photo[Kinked cable - example of damage from improper handling]

== Retrieval

For detailed retrieval procedures including cable coordination, see @ch-aries or @ch-ibak.

== Heavy Root Intrusion

Heavy root balls (consuming most of the pipe diameter) are typically not passable with crawlers. Do not force the crawler through - document the condition and footage location.

== Crawler-to-Push Handoff

When the crawler cannot complete an inspection, you may need to retry with a push camera. Keep organized records to ensure nothing is missed.

*When to hand off:*

- Crawler cannot pass obstruction (roots, debris, offset)
- Pipe diameter too small for crawler
- Angle too sharp for crawler to navigate

*Procedure:*

+ Document the stoppage in your crawler log with footage and reason (e.g., "Requires push - offset \@ 45.2'")
+ Complete all crawler work for the day first
+ Start a separate "Pushes" section in your log (new page recommended)
+ Re-list each lateral that needs push camera inspection
+ Attempt each lateral with push camera
+ Log results under the Pushes section

*Log format for pushes:*

List the full address (including street name), access point, segment, and result. Example:

```text
Pushes
108/110 Drury Ln  F-OL  95.2 ✓
104/106 Drury Ln  F-OL  47.8 ✓
```

#tip[House numbers alone are not unique - multiple streets in a project area may have the same numbers. "108" is ambiguous; "108 Drury Ln" is not.]

This separation keeps your crawler results and push results organized and prevents laterals from being overlooked.

== Collapsed vs Deformed Pipe

- *Collapsed pipe:* The pipe is broken - you'll see fractures, separated sections, or pieces of pipe material. Do not attempt to push through.
- *Deformed pipe:* The pipe is bent or compressed but still intact - no visible breaks, just a changed shape. May be passable with caution.

Do not attempt to push through collapsed sections. Document the condition and report.

== Advanced Procedures

=== Drop Connect

A drop connect is when the manhole inlet is elevated on the side of the manhole rather than at the bottom. This is one of the most advanced procedures.

*Why It's Difficult:*

The manhole opening at street level is much smaller than the interior diameter below. The elevated inlet is positioned too far to the side for your winch to reach directly.

*Procedure:*

+ Lower the crawler to inlet level using the winch
+ Swing the crawler over to get the front into the inlet
+ Switch to the crawler cable to pull it further in
+ Detach the winch (it cannot reach far enough to help further)
+ Hold the crawler cable firmly - the crawler will fall if you let go
+ Pull the crawler over until the wheels touch and pull it into the pipe
+ Use poles to help push in if needed

#photo[Drop connect diagram showing elevated inlet position and crawler swing path]

#warning[Once you detach the winch and are holding only the crawler cable, you are the only thing preventing the crawler from falling. Maintain a firm grip at all times.]

=== Trunk Lines

Trunk lines carry combined flow from multiple mains to the treatment plant. They can have:

- Fast-moving water
- High water levels
- Enough force to drag a crawler away

Keep the winch attached while lowering and judge your level of risk before committing the crawler. If conditions are too dangerous, note it in your log and contact your PM.

== Stuck Equipment

If the crawler gets stuck, try these retrieval techniques before escalating:

+ *Reverse and retry* - Back up slightly (maintaining cable tension), then re-approach at a different angle
+ *Use steering* - Zero-radius steering (IBAK) or track adjustments can help maneuver around obstacles
+ *Adjust cable tension* - Sometimes slight slack or tension changes free the crawler
+ *Rock the crawler* - Alternate forward/reverse gently to work past the obstruction

If the crawler remains stuck after troubleshooting:

+ Stop all retrieval attempts - continued pulling can damage equipment or cables
+ Document the location and situation (footage, pipe conditions, what happened)
+ Contact your PM for guidance
+ Do not cut the cable without authorization

Excavation may be required to retrieve equipment. Your PM will coordinate with the utility owner if needed.

== Common Mistakes

#table(
  columns: (1fr, 1fr, 1fr),
  table.header([*Mistake*], [*Consequence*], [*Prevention*]),
  [Lowering crawler into drop connect without checking], [Crawler falls and is destroyed], [Always look into manhole before lowering - check for drop connects],
  [No cable edge protection], [Cable jacket cuts on manhole lip, cable damage], [Verify roller or padding is in place at every step],
  [Exceeding 30 ft/min], [Miss defects, blurry video, NASSCO issues], [Use cruise control, maintain consistent speed],
  [Incomplete inspection], [Undetected cross bores], [Document exactly where inspection stopped and why],
  [Backing up without cable retrieval], [Crawler runs over its own cable], [Follow the 6-inch rule - never reverse more than 6 inches without pulling cable],
  [Forcing through obstructions], [Stuck or damaged crawler], [Stop, assess, try alternate approaches],
)

== Per Inspection

Redos are costly - they waste a truck roll, lose production time, and erode trust. Before moving to the next segment, verify your work is complete:

- #checkbox() Recording started and stopped properly (not a black or zero-length file)
- #checkbox() Header visible and correct throughout
- #checkbox() Observations coded at correct footage locations
- #checkbox() Log entry complete with result code
- #checkbox() Map updated to reflect what you inspected
- #checkbox() Incomplete work documented with reason and footage reached

== Documentation

See @ch-docs for logging and mapping requirements.
