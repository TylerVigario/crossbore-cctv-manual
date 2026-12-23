#import "../lib/functions.typ": photo, tip
#import "../lib/variables.typ": img_dir, photo-needed

= IBAK Crawlers <ch-ibak>

This chapter covers IBAK crawler equipment, setup, and maintenance. For universal inspection procedures, see @ch-crawler-proc.

== Quick Comparison

#table(
  columns: (auto, auto, auto),
  table.header([*Feature*], [*T76*], [*T66*]),
  [Mainline range], [6" - 60"], [4" - 30"],
  [Lateral launch], [Yes (LISY - 120 ft)], [No],
  [Cable length], [1,640 ft], [1,000 ft],
  [Best for], [Large mains, lateral launch], [Small pipes, tight access],
)

Both crawlers turn in place and level themselves automatically. They're built tough.

#figure(
  photo-needed,
  caption: [IBAK T76 mainline crawler],
)

#figure(
  photo-needed,
  caption: [IBAK T66 mini crawler],
)

== T76 with LISY

The T76 is built for big pipes. You get two attachments:

- *Elevator attachment:* Raises the camera above water in the pipe.
- *LISY (Lateral Inspection System):* Lets you launch into laterals, similar to the Aries LETS.

You can only use one attachment at a time. Pick the one you need before you start.

=== Cameras

*Orpheus (mainline only):*

Use Orpheus with the elevator for mainline work. Don't use Orpheus with LISY.

#table(
  columns: (auto, 1fr),
  table.header([*Feature*], [*Specification*]),
  [Pipe range], [6" - 120"],
  [Zoom], [10x optical / 12x digital],
  [Pan/tilt], [240° (+/- 120°)],
  [Lighting], [10+2 high power LEDs],
  [Features], [Auto-upright, LaserScan profile analysis],
)

*Orion SD with Kiel Stick (LISY lateral launching):*

Use Orion SD with the Kiel Stick when you need to launch into laterals.

#table(
  columns: (auto, 1fr),
  table.header([*Feature*], [*Specification*]),
  [Lateral pipe range], [4" - 48"],
  [Zoom], [16x digital],
  [Pan], [+/- 120°],
  [Lighting], [12 high power LEDs],
  [Features], [Built-in laser measurement, integrated sonde],
)

=== Specifications

#table(
  columns: (auto, auto, auto),
  table.header([*Feature*], [*T76 Mainline*], [*LISY Lateral*]),
  [Pipe range], [6" - 60"], [4"+ (with Orion/Kiel Stick)],
  [Cable length], [1,640 ft (500m)], [120 ft pushrod],
  [Pan range], [360° continuous], [180°],
  [Tilt range], [ATC compensated], [45°],
)

=== When to Use

- Large diameter mainlines (6" and up)
- Long runs requiring extended cable length
- Lateral inspections from mainline access
- Situations where Aries systems cannot reach

=== Setup

Start with the deployment steps in @ch-crawler-proc. Then:

+ Park the truck so the cable reel lines up with the manhole. Keep the cable path straight. No sharp bends.
+ Select camera for the job: Orpheus with elevator for mainline-only, Orion SD with Kiel Stick for lateral launching.
+ Attach the camera head. Make sure the connection is tight and the cable isn't twisted.
+ Power up. Check the video on your monitor. Test pan, tilt, and lights.
+ Lower the crawler into the manhole with the winch. Line it up with the pipe.

=== Elevator Operation

The elevator lifts the Orpheus camera above water in the pipe.

- Use the elevator when water depth would obscure the camera view
- Raise/lower the elevator to maintain optimal camera height

#photo[T76 with elevator raised above water level in pipe]

=== Lateral Launching (LISY)

The LISY attachment pan/tilts to aim the Orion SD push camera into lateral connections.

*Launch procedure:*

+ Position crawler centered on the lateral tap
+ Aim LISY gantry toward the lateral opening (180° pan, 45° tilt range)
+ Extend Orion SD with Kiel Stick into lateral at controlled speed
+ Continue until reaching foundation wall or obstruction
+ Record footage achieved and result
+ Retract push camera fully before moving crawler

#photo[LISY gantry extended with Orion SD entering lateral]

*Failed tap entry:*

Sometimes you cannot enter a lateral despite multiple attempts. Common causes include protruding taps, corroded/collapsed openings, severe angles, or debris at the connection.

When you cannot enter a tap:

+ Document the attempt (footage location, reason for failure)
+ Note "Recommend push from cleanout" or other alternate access method
+ Move on to the next tap - do not force equipment into compromised openings

Failed tap entries are common. Document thoroughly so the PM can plan alternate access.

=== T76 Wheel Configuration

The T76 uses different wheel sizes for different pipe diameters:

#table(
  columns: (auto, auto, 1fr),
  table.header([*Wheel Size*], [*Pipe Range*], [*Types Available*]),
  [Wheel 78 (3")], [6"], [Standard rubber, Tungsten carbide],
  [Wheel 93 (3.5")], [8"], [Standard rubber, Hard/Soft treaded, Granulated],
  [Wheel 108 (4.25")], [10"], [Standard rubber, Granulated],
  [Wheel 130 (5")], [12"], [Standard rubber, Granulated],
  [Pneumatic 200x50], [16"+], [Pneumatic tire],
  [Pneumatic 3.00-4], [24"+], [Large pneumatic],
  [Pneumatic 4.00-4], [24"+], [Extra-large pneumatic],
)

*Wheel types* (same as T66 - see T66 section for descriptions).

Choose the largest wheel that fits comfortably in the pipe. For pipes 16" and larger, pneumatic tires provide better stability and traction.

#photo[T76 wheel sizes - small rubber wheels and pneumatic tires]

== T66 (Mini Crawler)

The T66 is a compact crawler for smaller pipes and tighter access than the Aries crawlers or T76 can handle.

#figure(
  photo-needed,
  caption: [IBAK T66 compact crawler],
)

=== Specifications

#table(
  columns: (auto, 1fr),
  table.header([*Feature*], [*Specification*]),
  [Pipe range], [4" - 30"],
  [Cable length], [1,000 ft (300m)],
  [Steering], [Zero radius],
  [Tilt compensation], [Automatic (ATC)],
)

=== When to Use

- 4" to 12" pipe diameter (optimal range)
- Lateral lines where push camera cannot reach
- Access points too small for Aries crawlers or T76
- When larger crawlers cannot pass due to protruding taps, partial collapses, or debris

=== Setup

+ Position reel near access point with clear cable path
+ Connect camera head to crawler body - ensure locking mechanism clicks
+ Power on and verify video/controls before insertion
+ Hand-feed crawler into pipe opening or lower with winch for manhole access
+ Zero footage counter at pipe entry

=== T66 Wheel Configuration

The T66 uses different wheel sizes for different pipe diameters:

#table(
  columns: (auto, auto, 1fr),
  table.header([*Wheel Size*], [*Pipe Range*], [*Types Available*]),
  [Wheel 52 (2")], [4"], [Standard rubber, Tungsten carbide],
  [Wheel 70 (2.75")], [5"], [Standard rubber, Tungsten carbide],
  [Wheel 93-66 (3.5")], [6"], [Standard rubber, Tungsten carbide, Treaded],
  [Wheel 122-6 (4.75")], [8"], [Standard rubber, Treaded, Granulated],
  [Wheel 140-6 (5.5")], [10"], [Standard rubber],
  [Pneumatic 6x1¼], [16"+], [Pneumatic tire],
)

*Wheel types:*

#table(
  columns: (auto, 1fr),
  table.header([*Type*], [*Best For*]),
  [Standard rubber], [General use],
  [Hard treaded (brown/PUR)], [Smooth pipes, better grip],
  [Soft treaded (black/NBR)], [Slippery conditions],
  [Granulated], [Extra grip in wet conditions],
  [Tungsten carbide], [Plastic or relined pipe],
  [Pneumatic], [Larger pipes (16"+)],
)

Use the largest wheel that fits the pipe. Pick the wheel type to match pipe conditions.

#photo[T66 wheel types - rubber, treaded, granulated, tungsten carbide, pneumatic]

== Operation Tips (Both Systems)

- *Steering:* Both systems can turn in place. Use zero radius steering to get out of tight spots.
- *Tilt compensation:* ATC keeps the camera level for you.
- *Traction issues:* If the pipe is slippery, add a little cable tension from the reel to help the crawler move.
- *Grease buildup:* Grease makes wheels slip. Clean them between runs.

== Retrieval

See @ch-crawler-proc for cable protection principles.

IBAK systems can pull the cable back automatically as the crawler reverses. Make sure the reel is on and the clutch is engaged.

#tip[Auto-retrieval can be toggled off. Cable protection principles still apply if operating manually.]

*T76 with LISY retrieval:*

+ Retract LISY push camera fully before moving mainline crawler
+ Pull back using the main crawler reel while keeping cable tension
+ Lift crawler with winch once it clears the pipe opening
+ Clean camera and crawler immediately after retrieval

*T66 retrieval:*

+ Pull back using the crawler reel while keeping cable tension
+ Lift crawler with winch (manhole access) or hand-retrieve (cleanout access)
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

+ Clean crawler and camera with fresh water. Remove all grit, grease, and debris from wheels and chassis.
+ Inspect wheels for damage and debris buildup. Clean wheel adjustment mechanisms.
+ Check cable for cuts, kinks, or exposed wiring.
+ Verify all connections are secure and locking mechanisms function properly.
+ *T76 with LISY:* Clean the LISY gantry and push camera. Check pushrod for damage.

== Limitations

*T76:*

- Maximum mainline run: 1,640 feet
- Mainline diameter: 6" to 60"
- LISY push distance: 120 feet
- Large size limits access in tight locations

*T66:*

- Maximum mainline run: 1,000 feet
- Pipe diameter: 4" to 30" (optimal 4" to 12")
- Cannot navigate 90-degree bends or P-traps
- Less stable in pipes larger than 12" - camera may tip

*Both systems:*

- Cannot navigate sharp bends - cable will rub on corners
- Requires relatively clean pipe - heavy debris may cause stuck crawler
- Offset joints greater than 2" may block passage

== Troubleshooting

=== Crawler Stuck

See @ch-crawler-proc for general stuck retrieval techniques. IBAK-specific considerations:

- T76's larger size makes it more prone to getting wedged in deteriorated pipe
- If stuck during LISY operation, retract the push camera first before attempting crawler retrieval
- Zero radius steering can help maneuver out of tight spots - try turning in place before pulling back

=== Traction Issues

If the crawler loses traction:

- Check wheel type matches pipe conditions
- Clean wheels of grease and debris
- Try slight cable tension from the reel
- Heavy grease may require cleaning the pipe first

=== Video Quality Issues

*Common issues:*

- *Foggy/blurry image:* Clean lens and apply Rain-X. If fogging recurs quickly, check camera pressurization (IBAK cameras use dry air pressurization - low pressure triggers an alert on the controller).
- *No image:* Check cable connections at both ends. IBAK cables can develop issues after retermination - voltage may need adjustment on the cable drum.
- *Poor lighting:* Dim or dead LEDs indicate the camera needs repair.
- *Static/interference:* Usually indicates cable damage. Bad cables can cause video issues even with good equipment - isolate whether the problem is cable or camera.

*When can you keep working with degraded video?*

- *Continue work* if you can clearly identify pipe features, connections, and potential cross bores
- *Discuss with PM* if there's color distortion or reduced clarity - footage may still be acceptable depending on project requirements
- *Stop and report* if image flickers, cuts out intermittently, or is too degraded to reliably identify defects

== When to Report Issues

#table(
  columns: (auto, auto),
  table.header([*Issue*], [*Report to PM*]),
  [Video quality degradation (cleaning doesn't fix)], [Immediately],
  [Crawler motor struggling or unusual sounds], [Immediately],
  [Wheel adjustment mechanism not holding], [Immediately],
  [Cable damage (cuts, kinks, exposed wires)], [Immediately],
  [LISY pan/tilt not responding (T76)], [Immediately],
  [Any component not functioning as expected], [Immediately],
)
