#import "../lib/functions.typ": photo, warning, tip
#import "../lib/variables.typ": img_dir, photo-needed

= Job Requests & Cross Bore Identification <ch-jobs>

This chapter covers how to read job requests, understand your inspection scope, and identify cross bores. The steps are the same for every job - only the scope changes.

== Understanding Your Scope

Every job comes with a scope map. It shows you what to inspect. Inspect everything inside the scope. Do not inspect anything outside it.

=== Reading Scope Maps

#photo[Sample scope map with annotations]

Common elements:

- *Highlighted segments* - Areas requiring inspection
- *Manhole IDs* - Access points
- *Property addresses* - For lateral identification
- *Bore path* - Where gas line was/will be installed (cross bore jobs)

=== Pre vs Post Inspection

#table(
  columns: (auto, auto, auto, auto),
  table.header([*Timing*], [*Purpose*], [*Scope*], [*Surface Marking*]),
  [Pre-construction], [Document conditions before boring], [Exhaustive - 100% of scope], [Required - mark all pipes],
  [Post-construction], [Verify no cross bores created], [Targeted - bore path intersections], [Not required],
)

*Pre-inspection:* Inspect every foot of pipe in the scope. Mark it on the surface. The boring crew relies on your marks to avoid hitting sewer lines. This is detailed work. You are inspecting and locating.

*Post-inspection:* Inspect only the segments listed in the request. Focus on where the bore path crossed sewer lines. You do not need to mark the surface, but use your locator to keep track of distances and locations.

== Request Types

#table(
  columns: (auto, auto, auto, auto, 1fr),
  table.header([*Request Type*], [*Mainlines*], [*Laterals*], [*Surface Marking*], [*Notes*]),
  [Pre-Construction], [All in scope], [All in scope], [Required], [100% coverage before boring begins],
  [Post-Construction], [As specified], [As specified], [-], [Verify no cross bores created],
  [Lateral Locate Only], [-], [As specified], [Required], [Surface marking only (no video)],
)

*Post-construction requests* may specify segments in different ways:

- *Specific segments* - Access-to-access for mainlines, or specific addresses/laterals
- *Scope map* - When no pre-construction inspection was performed (common for electric boring, which requires post but not pre)

=== Applicant Installs

Some jobs come through third-party contractors doing work for PG&E rather than PG&E directly. The requirements are the same - they still come from PG&E. Maintain the same quality standards regardless of who requested the work.

== Standard Workflow

+ *Review scope map* - Identify all required segments
+ *Plan equipment* - Match to pipe sizes and access points
+ *Coordinate with QA* - Confirm schedule and communication
+ *Inspect mainlines* - Travel upstream, launching into laterals as encountered
+ *Complete lateral coverage* - Push camera from cleanouts for any laterals not reachable from mainline
+ *Document everything* - Log and map every segment

== Cross Bore Identification

The primary purpose of this work is to find cross bores. Everything else - scope management, surface marking, documentation - supports that mission.

=== What a Cross Bore Looks Like

#figure(
  photo-needed,
  caption: [A gas line crossing a sewer pipe, as the camera shows it],
)

*Visual indicators:*

- A pipe or cable running *laterally through* the sewer pipe
- Yellow or orange plastic (gas lines) or black (other utilities)
- May show signs of boring process (rough edges, debris)
- The intruding line passes through both walls of the sewer pipe
- Obstruction that doesn't look like typical roots or debris

*Do not confuse with:*

- Lateral taps (connect at an angle, don't pass through)
- Root intrusion (organic, fibrous appearance)
- Debris buildup (irregular, not a solid pipe shape)

=== Cross Bore Response

If you see a possible cross bore, stop.

+ *STOP* the inspection immediately
+ *Do NOT* touch or disturb the cross bore
+ *Mark* the footage location
+ *Contact PM* immediately
+ *Secure* the area if needed
+ *Document* with video and photos

Your PM will coordinate with the utility company. Never continue past a cross bore without authorization.

#warning(title: "Critical")[A cross bore is a life-safety issue. The gas line may be under pressure. Do not touch it, do not attempt to verify by contact, and do not allow anyone else to disturb it.]

== Incomplete Inspections

If you can't finish a segment, write down why and what needs to happen next. This tells your PM what it will take to get the job done right.

#table(
  columns: (auto, 1fr),
  table.header([*Reason*], [*Recommended Action*]),
  [Roots/debris blocking passage], [Jetting],
  [Grease buildup], [Jetting],
  [No cleanout access], [Cleanout install],
  [Cannot reach customer (locked gate, no response)], [Customer access (C/A)],
  [Collapsed or deformed pipe], [Note in log - repair required],
  [Offset joints impassable], [Note in log - may require jetting or alternate access],
)

=== Handling Obstructions

*The push test:* Push gently against the blockage to see if it moves or gives.

- *Soft/squishy* - Likely passable with careful pushing
- *Solid/hard* - Stop. Do not force equipment through.

Write down every blockage: where it is, how far you got, why you stopped, and what should be done to finish.

== When in Doubt

If you aren't sure what needs to be inspected, stop and check.

+ Review the job request and map again
+ Contact your PM for clarification
+ Document scope questions in your log

#tip[Inspecting outside scope wastes time. Missing required segments means returning to the site. A quick call to your PM prevents both.]
