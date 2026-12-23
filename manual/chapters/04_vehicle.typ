#import "../lib/functions.typ": checkbox, photo, warning, tip

= Vehicle Operations & Maintenance <ch-vehicle>

== Morning

Complete before leaving the yard each day:

- #checkbox() Walk around - check for damage, flat tires, leaks
- #checkbox() Check fluid levels (oil, coolant, windshield washer)
- #checkbox() Verify fuel level (minimum 1/4 tank) - company fuel card on driver sun visor
- #checkbox() Test all lights (headlights, brake lights, turn signals, hazards)
- #checkbox() Check and adjust mirrors
- #checkbox() Confirm backup camera/sensors working
- #checkbox() Verify cargo is secured
- #checkbox() Confirm all required equipment is present

== End of Day

Before leaving the jobsite or returning to the shop:

- #checkbox() Shut down generator
- #checkbox() Secure all equipment (locked compartments)
- #checkbox() Remove trash from vehicle (use hotel trash if needed to prevent overflow)
- #checkbox() Close and lock all doors and compartments

== Vehicle Positioning

Where you park the truck matters. It protects you and makes your work easier.

=== Street Work

- Always park with the truck between you and traffic. If a car comes through, it hits the truck first.
- Work from the side away from traffic.

#photo[Diagram showing proper truck positioning for street work]

=== Residential Driveways

- Do not block driveways if you can avoid it.
- If you have to block a driveway, let the resident know.
- Be ready to move if the resident needs to get out.

=== Intersections

At intersections, keep the main through lanes clear. Most intersections have two directions where traffic does not stop. Keep those open. If the intersection is busy or complicated, you may need professional traffic control.

=== Hills and Slopes

*Vehicle:*

- Always set the parking brake
- Turn wheels toward curb (downhill) or away from curb (uphill)
- Chock wheels if towing a trailer

*Working:*

- Watch for equipment that can roll, like reels, tools, or manhole covers.
- Stand uphill of heavy equipment when you can.
- Watch your footing on steep slopes.

== Truck Inventory

#tip[This is the complete list of equipment that must be on your truck at all times. Other chapters reference specific items, but use this list to verify your truck is fully stocked during weekly checks and before new projects.]

=== Inspection Equipment

#table(
  columns: (auto, auto, 1fr),
  table.header([*Item*], [*Qty*], [*Notes*]),
  [Launcher crawler], [1], [See Ch 9 (Aries) or Ch 10 (IBAK)],
  [Mini crawler], [1], [See Ch 9 (Aries) or Ch 10 (IBAK)],
  [Large push reel], [1], [See Ch 12 (Push Equipment)],
  [Mini push reel], [1], [See Ch 12 (Push Equipment)],
  [Push bucket], [1], [Contents listed in Ch 12 (Push Equipment)],
  [Locator], [1], [See Ch 8 (Locating)],
)

=== Traffic Control Equipment

#table(
  columns: (auto, auto, 1fr),
  table.header([*Item*], [*Qty*], [*Notes*]),
  [Cones], [20+], [See Ch 6 (Traffic Control)],
  [Road Work Ahead signs], [4], [],
  [Portable sign stands], [4], [Non-spring type],
  [Barricades], [2], [],
  [Keep Right signs], [2], [],
  [Right Only sign], [1], [],
  [Left Only sign], [1], [],
)

=== Safety Equipment

#table(
  columns: (auto, auto, 1fr),
  table.header([*Item*], [*Qty*], [*Notes*]),
  [Gas meter with sampling hose], [1], [See Ch 2 (Safety)],
  [Gas recharge tank (full setup w/ regulator & clip)], [1], [],
  [Spare gas recharge tank], [1], [],
  [Manhole safety gate], [1], [],
  [Disposable gloves], [Box], [],
)

=== Tools

#table(
  columns: (auto, auto, 1fr),
  table.header([*Item*], [*Qty*], [*Notes*]),
  [Walkie-talkies], [2], [],
  [3" pipe with 45° street elbow], [1], [],
  [Garden hose (3/4", 50')], [1], [],
  [Walk-wheel (measuring wheel)], [1], [],
  [Manhole pick], [1], [],
  [Sledgehammer], [1], [],
  [Mini-sledgehammer], [1], [],
  [Hand-guarded chisel], [1], [],
  [Socket set (metric)], [1], [],
  [Socket set (American)], [1], [],
  [Bit driver set], [1], [],
  [Test plugs (4")], [4], [],
  [Test plugs (3")], [3], [],
)

== Weekly Maintenance

Weekly maintenance keeps your truck and gear ready. If you skip it, you risk breakdowns in the field.

=== Vehicle Maintenance

- *Blow out the van* - Remove all dust and debris from interior
- *Wipe down surfaces* - Dashboard, seats, equipment mounts
- *Wash exterior* - Remove dirt, mud, and road grime
- *Check tire pressure* - Adjust to proper PSI
- *Check fluid levels* - Top off as needed
- *Report any issues* - Note problems for shop attention

=== Restocking

Make sure you have enough supplies for the week. Running out means lost time on the job.

- Traffic control equipment (cones, signs)
- Cleaning supplies (Simple Green, rags)
- PPE replacements if needed
- Office supplies (paper, pens, markers)
- Forms and documentation materials

== Generator (Onan) Operation

The Onan generator runs your inspection gear. Know how it works and how to fix common problems so you can stay in the field.

#warning[Generator exhaust contains CO. Position your truck so exhaust points away from open manholes and work areas. CO accumulates in low areas and can trigger gas meter alarms or cause exposure.]

=== Reading Blink Codes

After a fault shutdown, the status indicator light blinks in a pattern:

- *2 blinks* = Low oil pressure
- *3 blinks* = Service fault (has a two-digit code - see below)
- *4 blinks* = Overcrank (engine didn't start within 30 seconds)

*To get the two-digit code (when you see 3 blinks):*

+ Press *Stop* once
+ Count the first set of blinks (1-5) - this is the tens digit
+ After a brief pause, count the second set of blinks (1-9) - this is the units digit
+ Example: 3 blinks, pause, 6 blinks = Code 36

The fault code stops blinking after 5 minutes. Press *Stop* three times quickly to restore blinking.

#tip[The last fault logged will continue to blink even after you've fixed the problem. This is normal.]

=== Codes You Can Fix in the Field

#table(
  columns: (auto, auto, 1fr),
  table.header([*Code*], [*Problem*], [*What to Do*]),
  [2], [Low oil pressure], [Check oil level and add oil if low. Drain excess if overfilled. See note below.],
  [4], [Overcrank], [Check fuel level. Prime by holding Stop/Prime for 30 seconds. Check that fuel valve is open.],
  [13], [Undervoltage], [Reduce electrical load - turn off equipment, especially A/C.],
  [15], [Underfrequency], [Reduce electrical load - turn off equipment, especially A/C.],
  [22], [Governor overload], [Reduce electrical load. Check/clean air filter. Check for blocked exhaust.],
  [32], [Low cranking speed], [Clean and tighten battery connections. Recharge or jump the battery.],
  [36], [Engine stopped unexpectedly], [Check fuel level. Check spark plug connections. Check/clean air filter.],
  [38], [Overcurrent], [Reduce electrical load, especially high-draw items like A/C.],
)

=== Codes That Require Service

These codes indicate internal problems - report to PM:

- *12* - Overvoltage
- *14* - Overfrequency
- *19, 23* - Governor/oil pressure switch faults
- *27, 29* - Voltage/battery sensing faults
- *31* - Overspeed
- *35, 37* - Controller/configuration faults
- *41-48* - Generator/processor/ignition faults
- *51-57* - Processor/sensor faults

=== Low Oil While Driving

If the generator shuts down while driving (especially on rough roads or during turns), this is usually low oil pressure caused by vehicle movement sloshing oil away from the pickup. The rocking motion reveals oil levels that are adequate when stationary but marginal when moving.

*Solution:* Check and top off oil. If this happens repeatedly, you're running too low between oil checks.

=== Quick Fixes for Common Situations

*Generator won't start (Code 4):*

+ Check fuel gauge - the generator runs out of fuel before the truck does (its pickup tube is higher in the tank)
+ Prime the fuel system: Hold Stop/Prime for 30 seconds
+ Try starting with the truck engine running - the alternator may provide enough voltage
+ Check that the fuel valve is open

*Generator shuts down under load (Codes 13, 15, 22, 38):*

+ You're drawing too much power - reduce the load
+ Turn off A/C, battery chargers, and non-essential equipment
+ Restart and add loads gradually

*Starter clicks but won't turn (Code 32):*

+ Clean battery terminal connections (both + and -)
+ Check connections at the genset too, not just the battery
+ Jump from the truck battery if needed
+ Battery may need replacement

*Status light is dead (no blinks at all):*

+ Try the other start switch (genset switch if remote doesn't work, or vice versa)
+ Clean and tighten battery connections
+ Battery may be completely dead - recharge or replace

#tip[The generator and truck share the same fuel tank, but the generator's fuel pickup is higher. Mark the "generator empty" point on your fuel gauge so you know when to stop the generator before it runs dry.]
