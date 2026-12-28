#import "../lib/functions.typ": photo, warning, tip
#import "../lib/variables.typ": img_dir, photo-needed

= Aries Crawlers <ch-aries>

This chapter covers Aries crawler equipment, setup, and maintenance. For universal inspection procedures, see @ch-crawler-proc.

== Quick Comparison

#table(
  columns: (auto, auto, auto),
  table.header([*Feature*], [*LETS*], [*Pathfinder*]),
  [Mainline range], [6" relined - 12"], [6" - 36"],
  [Lateral launch], [Yes (up to 150 ft)], [No],
  [Wheel type], [Black wheels], [Red wheels],
  [Best for], [Standard mains with laterals], [Large diameter, mainline-only],
)

Both systems work best traveling upstream (against the flow) in pre-cleaned sewers.

#figure(
  photo-needed,
  caption: [The Aries LETS crawler and its lateral launcher],
)

#figure(
  photo-needed,
  caption: [The Aries Pathfinder crawler],
)

== Control System

The Aries crawler is controlled with a gamepad (Xbox or PlayStation style) through the control software supplied with your system. Before powering on, make sure the correct mode is selected:

- *Normal:* Pathfinder mainline crawlers (TR3300, TR3310/TR3320, TR3400)
- *LETS:* Lateral launch system

Equipment selection is locked while powered on - you must power off to change mode, tractor, or camera.

=== Normal Mode Controls

#table(
  columns: (auto, 1fr),
  table.header([*Input*], [*Action*]),
  [Left stick], [Drive: forward/reverse/left/right],
  [Right stick], [Camera: pan and rotate],
  [LB / LT], [Speed up / speed down],
  [RB / RT], [Zoom in / zoom out],
  [Y / A], [Focus near / focus far],
  [B / X], [Iris close / iris open],
  [D-pad up/down], [Lift up / lift down],
  [D-pad left], [Aux light toggle],
  [D-pad right], [Camera select],
  [Left stick click], [Cruise control],
  [Right stick click], [Camera home],
  [Back], [Sonde toggle],
)

=== LETS Mode Controls

In LETS mode, the face buttons and bumpers/triggers change to control the gantry and lateral launch instead of camera functions.

#table(
  columns: (auto, 1fr),
  table.header([*Input*], [*Action*]),
  [Left stick], [Drive: forward/reverse/left/right],
  [Right stick], [Camera: pan and rotate],
  [LB / LT], [Speed up / speed down],
  [Y / A], [Gantry up / gantry down],
  [X / B], [Gantry left / gantry right],
  [RB / RT], [Launch out / launch in],
  [D-pad up/down], [Focus near / focus far],
  [D-pad left], [Camera select],
  [D-pad right], [Video source toggle (lateral/crawler)],
  [Left stick click], [Cruise control],
  [Right stick click], [Camera home],
  [Back], [Sonde toggle],
)

=== Cruise Control

Cruise control holds your current speed when you release the stick. Click left stick to engage, click again to disengage. Pushing the stick in the opposite direction also disengages. Use it for consistent speed during mainline runs.

=== Controller Lockout

Hold Start + click left stick to freeze all gamepad input while keeping the system powered on. Use this when setting down the controller to prevent accidental input. Same combo to unlock.

=== Controller Disconnect

If the gamepad disconnects mid-operation, all movement stops immediately but power stays on. Reconnect the controller to resume.

=== Overcurrent Protection (LETS)

In LETS mode, the system monitors tractor current. If the crawler draws too much power (typically when jammed against an obstacle), the software automatically kills speed to protect the equipment. If this happens, back off, clear the obstruction, and resume.

== Setup

Follow the deployment sequence in @ch-crawler-proc, then:

+ Position the truck so the cable reel has a clear path to the manhole. Avoid sharp cable bends.
+ Attach camera head to crawler. Check connection is secure and cable is not twisted.
+ Power on system and verify video signal on monitor. Test pan/tilt and lights.
+ Lower crawler into manhole using the winch. Align with target pipe opening.

== Driving

- *Cruise control:* Use cruise control (left stick click) to maintain consistent speed within NASSCO limits (see @ch-crawler-proc).
- *Obstacles:* If crawler struggles, reverse slightly then re-approach. Do not force through debris.

#warning[Do not toggle the crawler motor between forward and reverse at full speed. Always reduce speed before changing direction. Rapid direction changes damage the transmission.]

== Lateral Launching (LETS Only)

The LETS front gantry moves left, right, up, and down to aim the push camera into lateral connections.

=== Launch Procedure

+ Position crawler centered on the tap
+ Aim gantry toward the lateral opening (Y/A for up/down, X/B for left/right)
+ Extend push camera into lateral (RB to launch out)
+ Use PTZ and steering finger to navigate bends
+ Continue until reaching foundation wall or obstruction
+ Record footage achieved and result
+ Retract push camera fully before moving crawler (RT to launch in)

#photo[LETS gantry aimed at lateral tap, push camera entering opening]

=== Tips

- Remove the push camera skid when inspecting 3 or 4-inch laterals for better maneuverability
- Make sure the last movement before launching is forward toward the lateral - this locks the crawler so it won't be pushed backward as the push camera ascends
- After positioning the push camera into the lateral opening, lower the chute slightly to relieve push cable tension while still providing support

=== Reaching the Foundation

Your helper tracks the camera as you launch. When you reach the foundation, they confirm you are at the structure.

=== Failed Tap Entry

Sometimes you can't enter a lateral, even after several tries. Common causes:

- *Protruding taps* - The tap connection protrudes into the mainline, blocking the launch angle
- *Corroded or collapsed tap* - The opening is compromised
- *Severe angle* - The tap angle is too sharp for the launch equipment
- *Debris or roots at connection* - Material blocking the opening

If you can't enter a tap:

+ Document the attempt. Note the footage location and reason for failure.
+ Note "Recommend push from cleanout" or other alternate access method
+ Move on to the next tap. Never force equipment into a compromised opening.

Failed tap entries are normal. Document each one so the PM can plan another way in.

== Wheel Configuration

Both systems use wheels sized to the pipe. LETS uses black wheels. Pathfinder uses red wheels. Each wheel is labeled with its size.

=== LETS (Black Wheels)

#table(
  columns: (auto, auto, 1fr),
  table.header([*Wheel Size*], [*Pipe Range*], [*Notes*]),
  [3-3/8"], [6" - 8"], [Standard small wheels],
  [4-3/8"], [8" - 10"], [Mid-range],
  [5"], [10" - 12"], [Large pipes],
)

=== Pathfinder (Red Wheels)

#table(
  columns: (auto, auto, 1fr),
  table.header([*Wheel Size*], [*Pipe Range*], [*Notes*]),
  [3-3/8"], [6" - 10"], [Standard small wheels],
  [4-3/8"], [8" - 12"], [Extended hub design],
  [5"], [10" - 18"], [Extended hub design],
  [8"], [18" - 36"], [Extended wheel kit (TR331X only)],
)

#photo[Wheel size comparison - LETS black wheels and Pathfinder red wheels side by side]

=== Wheel Selection

Choose the largest wheel that fits comfortably in the pipe. Larger wheels provide better traction and stability. When conditions vary (debris, joint offsets, partial collapses), having multiple wheel options lets you adapt - smaller wheels navigate obstacles better while larger wheels handle long runs more efficiently.

Match wheels to pipe size before deployment. Using undersized wheels causes the crawler to bottom out; oversized wheels cause instability.

== Retrieval

See @ch-crawler-proc for cable protection principles. Aries-specific retrieval:

*LETS retrieval:*

#tip[The LETS uses tandem cable retrieval - both the crawler cable and launch cable must retract together. Getting the clutch tension right is essential to avoid cable damage.]

+ Turn up the launch cable pull-back speed until you hear the motor
+ Increase the clutch click-by-click until the crawler begins to move, then immediately back off one click - this sets the tension for coordinated retrieval
+ Pull back using the main crawler reel - both cables will now retract together
+ Lift crawler with winch once it clears the pipe opening
+ Clean camera and crawler immediately after retrieval

If the clutch is too loose, the launch cable goes slack and can tangle. If too tight, it fights the crawler reel and stresses both cables. The "back off one click" method finds the sweet spot.

*Pathfinder retrieval:*

+ Pull back using the main crawler reel while keeping cable tension
+ Lift crawler with winch once it clears the pipe opening
+ Clean camera and crawler immediately after retrieval

== Daily Maintenance

=== Field Cleaning

Clean equipment throughout the day to maintain video quality and prevent buildup:

- Over the manhole (debris falls back in)
- Beside the manhole (spray debris into it after)
- At a homeowner's property with permission (use their outdoor spigot)
- Using the van's water supply

=== End-of-Day Cleaning

At the end of each workday:

+ Clean the entire unit with fresh water and a wire brush. Remove all grit, grease, and sand from rollers, chutes, and crawler.
+ Wipe down the winch cable with a clean rag. Keep hands clear of pinch points.
+ Inspect for damage: loose tracks, missing crawler feet, loose screws or bolts, frayed cables, broken fittings. Tighten or replace as required.
+ *LETS only:* Check the bellows (urethane covers on either side of the front-end). Debris inside compromises function. Rinse through the side slots. If debris remains, remove the bellows plate cover (4 screws) and clean manually.
+ *LETS only:* Do not set the crawler on top of the push cable - kinks fracture the internal fiberglass rod and affect camera travel.

== Limitations

*Both systems:*

- Cannot navigate 90-degree bends or sharp turns
- Requires relatively clean pipe - heavy debris may cause stuck crawler
- Offset joints greater than 2" may block passage
- Collapsed or severely deformed pipe sections are impassable

*LETS specific:*

- Maximum mainline run: 1,000 feet (cable length dependent)
- Mainline diameter: 6" relined to 12"
- Lateral push distance: Up to 150 feet (80 or 120-foot cable options)
- Protruding taps, corroded laterals, and short sags make lateral launching difficult

*Pathfinder specific:*

- Maximum mainline run: 1,000+ feet (cable length dependent)
- Mainline diameter: 6" to 36" (wheel and model dependent)

== Troubleshooting

=== Crawler Stuck

See @ch-crawler-proc for general stuck retrieval techniques. Aries-specific considerations:

- LETS is more prone to catching on offset joints due to the front gantry
- If stuck during lateral launch, retract the push camera first before attempting crawler retrieval
- The transmission warning above applies during retrieval - reduce speed before reversing

=== Video Quality Issues

Most video problems are caused by grease or debris on the lens. Clean the lens frequently during inspections.

*Common issues:*

- *Foggy/blurry image:* Clean lens and apply Rain-X. If fogging recurs quickly, check for moisture inside the camera housing.
- *No image:* Check cable connections at both ends. Secure connections with no image may indicate cable damage or camera failure.
- *Poor lighting:* Dim or dead LEDs indicate the camera needs repair.
- *Static/interference:* Usually indicates cable damage. Inspect for cuts, kinks, or exposed wiring.

*When can you keep working with degraded video?*

- *Continue work* if you can clearly identify pipe features, connections, and potential cross bores
- *Discuss with PM* if there's color distortion or reduced clarity - footage may still be acceptable depending on project requirements
- *Stop and report* if image flickers, cuts out intermittently, or is too degraded to reliably identify defects

== When to Report Issues

#table(
  columns: (auto, auto),
  table.header([*Issue*], [*Report to PM*]),
  [Fuzzy, distorted, or flickering video], [Immediately],
  [Dead or dim LED lights], [Immediately],
  [Cable damage (cuts, kinks, exposed wires)], [Immediately],
  [Crawler wheels slipping or motor struggling], [Immediately],
  [Pan/tilt not responding or erratic], [Immediately],
  [Water intrusion into camera or controller], [Immediately - stop use],
)
