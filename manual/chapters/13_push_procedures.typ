#import "../lib/functions.typ": photo, checkbox, warning, tip

= Push Procedures <ch-push-proc>

This chapter covers procedures for lateral inspection using push camera equipment. For equipment details, setup, and maintenance, see @ch-push-equip. For cross bore identification, pipe conditions, and result codes, see @ch-jobs.

== Quick Reference

#table(
  columns: (auto, 1fr),
  table.header([*Topic*], [*Reference*]),
  [Max run distance], [200 ft (standard) / 100 ft (mini) - see Ch 12],
  [String trick], [Straight-T cleanouts, branch access, direction control],
  [Result codes], [See Ch 3],
  [Video header], [Mainline: 4 lines / Lateral: 3 lines - see Video Overlay Requirements],
)

== When to Use Push Camera

Use a push camera for these jobs:

- Lateral inspection from surface access (cleanouts)
- Supplemental work (cleanout installs, jetting support)
- Situations where crawler equipment cannot reach

=== Access Options (in order of preference)

+ *Cleanout in yard* - Near property line or in easement
+ *Launch from mainline* - Through tap using lateral launch equipment (see @ch-aries, @ch-ibak)
+ *Roof vent* - Only if safe access available
+ *Escalate to PM* - When no other access exists, document and report for cleanout installation coordination

== Pushing Technique

Push reels require finesse, not force:

- *Feed smoothly:* Jerky movements cause the camera to flip or catch on joints
- *Rotate the reel:* Turn the entire reel left or right to steer the camera through bends
- *Resistance:* If you feel resistance, pull back 6-12 inches and try a different cable rotation
- *Never force:* Forcing past obstructions risks damaging the camera or getting stuck
- *Spring assist:* Use the cable's natural spring to "bounce" past minor obstacles

== Setup at Cleanout

+ *Prepare paperwork* - Log entry ready with address and lateral segment
+ *Prepare whiteboard* - Write house number clearly
+ *Position equipment* - Face push camera toward the cleanout, oriented in the direction you'll be traveling
+ *Record surroundings* - Show house number (whiteboard if number not visible on house) and perform a slow 360° pan of the surrounding area
+ *Begin descent* - Lower camera down the riser toward the invert

== Navigating the Cleanout

Most cleanouts are *sweep-T* style, which allow smooth transition from vertical to horizontal. However, you'll occasionally encounter *straight-T* cleanouts.

*For straight-T cleanouts:*

The camera has to make a sharp 90-degree turn. Don't scrape the camera head on the bottom of the pipe.

- Tie a string around the camera head before insertion
- Use the string to pull/guide the camera through the turn
- This protects the camera and gives you better control

== The String Trick

Tie a string around the camera head in the direction you need to go. This provides directional control in situations where the camera would otherwise go the wrong way:

- *Straight-T cleanouts* - These T-fittings have no sweep, so the camera drops straight down and hits the bottom of the pipe instead of entering the lateral. String directs it into the pipe.
- *Branch access* - Can reach branches up to 25 feet out (though not easily)
- *Any situation requiring direction* - Use string anytime you need the camera to favor one direction over another

== Navigating Bends

Laterals often have multiple bends between the cleanout and mainline. Use the pushing techniques described above - the key is technique, not force. If you can't pass an obstruction, document it and the footage reached.

=== 45-Degree Bends

- Slow down before the bend
- Rotate reel to guide camera around corner
- Let the cable's natural spring help navigate

=== Offset Joints

- Try different cable rotations
- Sometimes camera must "climb" the offset
- Document if impassable

=== Roots/Debris

- Document location and back out
- Do not push through root balls that could damage the lens

== Recognizing the Mainline Connection

When approaching the mainline from the lateral side:

- Almost always a *45° bend toward downstream* a few feet before the main
- You may see the larger diameter of the mainline
- The tap opening may be visible

From inside the mainline, taps are harder to identify - you're seeing them from a different angle.

== Branch Inspection

Branches are secondary lines connecting to the lateral (e.g., serving different fixtures or areas of a building).

At each branch connection encountered, record:

- Branch ID (B1, B2, B3...)
- Footage location
- Whether branch was inspected

Continue to foundation or endpoint, then record:

- Total distance achieved
- Result mark (see @ch-jobs)

If branch inspection is required, access with appropriate equipment and record as separate log entry (e.g., "100 Drury Ln L2 B1, F-B1")

== Video Overlay Requirements

Your video overlay is part of the permanent record. The header must be visible at all times during recording, and observations must be coded at the bottom of the screen.

=== Header Format

The header identifies the inspection and must remain visible throughout the recording.

*Mainline inspections (4 lines):*

+ Project name
+ Street name (with house number and unit if applicable)
+ Starting access point (downstream MH)
+ Ending access point (upstream MH)

*Lateral inspections (3 lines):*

+ Project name
+ Pipe segment: Address + Lateral ID + Branch ID (if applicable)
+ Lateral segment: Starting access point to ending access point (e.g., CO 1-M, M-F, F-B2)

The pipe segment identifies which lateral you're inspecting. The lateral segment identifies which portion of that lateral this inspection covers.

=== Coding Observations

Each observation during the inspection includes a code and a remark, displayed at the bottom of the screen, clearly separated from the header.

*Structure:*

- *Code* - The NASSCO observation code (e.g., TAP, RFM, DJL)
- *Remark* - Additional details (e.g., "4\" PVC tap at 9:00", "roots fine - 25%", "joint displaced 1\"")

Stop the camera at each observation, enter the code and remark, then continue. The footage counter in the OSD documents when each observation occurred.

=== Matching Video to Paper Log

Your video overlay must match your paper log. Before each inspection, verify the text on screen matches what you wrote down. This double-entry system catches mistakes - if one says something the other doesn't, investigate before moving on.

For text writer button functions (saving templates, changing colors, etc.), see @ch-push-equip.

== P-Trap Navigation

A P-trap is a U-shaped fitting. The camera enters one side (inlet), must navigate the bottom of the U, then exit the other side (outlet).

=== Why It's Difficult

The outlet opening faces sideways, not up. When your camera comes up the far side of the U, it naturally continues straight up toward the cap - not into the outlet.

*Do not force it.* If you feel resistance at the top of the U, the camera is hitting the cap, not entering the outlet. Pushing harder will kink your rodder cable. The cable cannot push through solid fittings.

=== Technique

+ Navigate through the bottom of the U
+ As you rise on the far side, the camera must "fall" into the outlet
+ If it won't fall in, pull back and try again with different rotation
+ Multiple attempts are normal - this takes practice

=== When to Stop

If you've made several attempts and can't get the camera to fall into the outlet, document the footage reached and move on. Some P-traps are simply not navigable with push equipment.

== Roof Vent Access

Some inspections require roof access for sewer vents. This is used when no other access exists. See @ch-safety for general roof access requirements.

=== Prohibited: Tile Roofs

Working on tile roofs is strictly prohibited due to:

- High damage risk - tiles crack easily under weight
- Safety hazard - broken tiles create unstable surfaces
- Liability - repair costs exceed inspection value

Action: Note inaccessibility in report and contact supervisor for alternatives.

=== Steep Slopes

Roof slopes steeper than 4:12 (approximately 18 degrees) require fall protection equipment. Slopes of 8:12 or greater are considered extremely steep.

Action: Contact supervisor for JSA review and fall protection requirements before proceeding.

=== Ladder Safety

When using ladders to access roof vents or elevated cleanouts:

- Inspect ladder for damage before each use
- Position at 4:1 angle (1 foot out for every 4 feet of height)
- Maintain 3-point contact at all times (two hands + one foot, or two feet + one hand)
- Never overreach - keep belt buckle between the rails
- Secure top and bottom when possible

== Special Systems

=== Septic/Cistern Systems

In some areas, the sewer line from a building goes to a septic tank or cistern instead of the city treatment plant.

Key point: If you can locate the septic tank (which is sometimes easier to find than other access points), you can use its inlet to inspect the lateral coming from the building.

=== Grease Traps

Grease traps are inline grease "filters" found on commercial properties, typically those with kitchens (restaurants, cafeterias, etc.).

- Inlet = closest hole to the building
- Outlet = furthest hole from the building

You can use either the inlet or outlet for inspection access, depending on which direction you need to inspect.

== Clearing Soft Blockages

The push camera can clear most soft blockages. Use the feel of the pushrod to assess what you are encountering:

- *Squishy/soft* - Likely debris, roots, or buildup that can be pushed through
- *Solid/hard* - May indicate pipe collapse or hard debris - do not force it

#warning(title: "Protect Your Lens")[The camera lens is delicate and expensive. If you feel solid resistance, stop pushing. Forcing the camera into a collapse or hard obstruction can scratch or crack the lens.]

== High Water Conditions

High water in laterals obscures the pipe and prevents effective inspection. Before documenting as incomplete, try these in-field solutions:

*Use a larger skid:*

A bigger skid elevates the camera above the water level. If water is shallow enough that a larger skid keeps the lens clear, you can continue the inspection.

*Push water with skid movement:*

Moving the camera forward can temporarily push water ahead, creating a clearer view. This works best in pipes with mild flow where water isn't continuously refilling.

*Dewatering with jetter (last resort):*

If high water persists and the inspection is critical:

+ Requires a cleanout on the downstream side past the sag/blockage
+ Use the jetter to pump water out through the downstream access
+ This is time-consuming and not always practical - confirm with PM before attempting

*When to document and move on:*

If you cannot achieve visibility after trying available options, document the condition ("high water - no visibility"), footage reached, and note for PM. Some laterals require return visits after conditions change.

== Camera Stuck

*Most common causes:*

- Offset joints - the camera catches on misaligned pipe sections
- Tight bends - especially when using equipment in smaller diameter pipe than recommended
- Severely deteriorated pipe with displaced joints

*Retrieval technique:*

+ Don't panic - most cameras can be retrieved
+ Try gentle back-and-forth movement
+ *Twist the cable while pulling back* - rotating the camera can help it come back over whatever edge caught it
+ If gentle techniques don't work, *pull the cable back forcefully* - a stuck camera must be retrieved, and the cable can handle significant tension
+ *Protect the cable from sharp edges* - when pulling hard, ensure the cable is not draped over sharp edges in or around the manhole that could cut or damage it
+ If the camera won't free after forceful attempts, contact PM for guidance
+ Consider accessing from the opposite direction

*Worst-case scenarios:*

A stuck camera deep under concrete can back up sewer service for numerous homes or even whole sections of a city. Regardless of how bad the situation, retrieval requires permits and excavation - there's no shortcut.

#tip(title: "Real example")[A mini push camera got stuck going down a roof vent in galvanized pipe. It caught at the bottom of the vent in a joint and couldn't be freed without cutting the homeowner's pipes - and not before the camera cable/pushrod was ruined. Equipment loss happens, but safety and property damage prevention come first.]

== Retrieval

- Pull cable back slowly and evenly
- Guide cable onto reel to prevent tangles and kinks
- Wipe cable with cloth as it comes out to remove debris
- Clean camera head immediately after retrieval

== Heavy Root Intrusion

The approach to heavy roots depends on root characteristics:

*In laterals (push camera):*

Root balls can often be pushed through with force, as the push camera is designed for this. However, use caution with large-diameter roots (thick woody roots as opposed to fine root masses) - these can damage the camera head or lens.

*When to stop:*

- If you see large woody roots that could scratch the lens
- If resistance feels like solid obstruction rather than flexible root mass
- If pushing harder causes the camera to deflect rather than advance

*Retrieval note:* Root masses can close around the camera head after you pass through. If you feel increased resistance when reversing, pull firmly - roots typically release easier than offset joints.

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
