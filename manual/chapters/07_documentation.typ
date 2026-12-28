#import "../lib/functions.typ": photo, checkbox, tip

= Documentation <ch-docs>

Log and map every inspection. Your records show what you did, prove the work is done, and back up the invoice.

#tip[Use college-ruled lined paper for logs. The office provides clipboards, binders, pens, markers, and paper. Verify you have adequate supplies before leaving the shop.]

== Project Pickup

Before starting a new project, pick up the job folder from the office. Review contents:

- Permits (encroachment, traffic control)
- Maps (scope maps, base maps)
- Job requests
- Contact info (PM, client, utilities)

Verify you have all required documents before leaving. Missing permits can shut down your workday.

== Daily Log

=== Log Header

Put the project name, your name, and the date at the top of every log sheet.

- Project name
- Operator name
- Date

Put the header on every page. No exceptions.

#photo[Log sheet header showing project name, operator name, and date]

=== What to Log

Log every attempt, even if it fails. Write down mainline and lateral inspections, access attempts, cleanout requests, and any cleaning or jetting. Keep notes short, but clear enough that someone else can follow what you did and what you found.

=== Result Codes

Mark each inspection with a result code:

#table(
  columns: (auto, auto, 1fr),
  table.header([*Mark*], [*Meaning*], [*Use When*]),
  [✓], [Successful], [Full segment inspected, clear video, no issues],
  [?], [Questionable], [Needs PM review - quality issues, possible defect, unusual conditions],
  [✗], [Unsuccessful], [Could not complete - blockage, access issue, equipment limitation],
)

=== Equipment Issues

Log equipment problems right away. This protects you and keeps maintenance on track.

Examples:

- "ML cable acting up - intermittent signal"
- "Switched to Aries - IBAK wheels not gripping"
- "Camera light flickering after MH 5"

Your log shows what happened. If something breaks later, your notes prove you reported it. Good notes save time and prevent arguments.

=== Mainline Inspection

Log every mainline inspection from one access point to the next. No shortcuts.

Required information:

- Access points (MH-to-MH, CO-to-MH, etc.)
- Result (OK, X-BORE, BLOCKED, etc.)
- Distance (tracked by equipment)
- Depth at specific locations (if required by client)

List every tap you see under the mainline entry. No combining.

- Address
- \@ Location (clock position)
- Lateral Segment
- Distance/Result

Never write '3 taps.' Each tap gets its own line.

#photo[Mainline inspection log showing MH numbers, result, distance, and individual tap entries]

=== Lateral Inspection

Log every lateral you inspect. This is the branch line from the property to the main.

Required information:

- Access point (CO, MH, or other)
- Direction or property identifier
- Result (OK, X-BORE, BLOCKED, etc.)
- Any branches or sub-laterals encountered
- Distance (tracked by equipment)

#photo[Lateral inspection log entry showing address, direction, result, branches, and distance]

=== Customer Access Attempts (C/A)

Log every attempt to contact a property owner or access their cleanout, even if unsuccessful.

Required information:

- Property address
- Date and time of attempt
- Notes (contact made, no answer, left card, gate locked, etc.)

#photo[Property access attempt log showing address, time, and notes]

=== Cleaning/Jetting

If you clean a pipe to clear debris or help the camera, log it.

Required information:

- Segment cleaned (MH-to-MH, CO-to-MH, etc.)
- Type of cleaning (jet, cable, manual rodding)
- Number of passes
- Final result (cleared, still blocked, partial)

#photo[Cleaning/jetting log showing segment, method, passes, and result]

=== Cleanout Request

If there's no cleanout and you need one, write up a request.

Required information:

- Property address
- Reason for request (no access, lateral inspection needed, etc.)
- Depth of lateral
- Surface type (dirt, concrete, asphalt, landscaping)

#photo[Cleanout request log showing address, reason, depth, and surface type]

=== Cleanout Install

If you install a cleanout, write down every detail. List all materials for cost tracking.

Required information:

- Property address
- Lateral/branch ID
- Install location (front yard, side yard, alley, etc.)
- Depth
- Materials used - be specific:
  - Pipe type, diameter, and schedule (e.g., "3' 4" Sch-40 PVC")
  - Fittings and adapters (e.g., "2x 4" CI-PL Fernco", "slip to threaded adapter")
  - Cleanout type (e.g., "2-way 3" c/o")
  - Cap type

#photo[Cleanout installation log showing address, location, depth, and detailed materials list]

== Mapping

Your map is a permanent record of pipe locations and becomes part of the project documentation. Update it after each inspection.

=== Mapping Principles

- *Accuracy:* Show the spatial relationship between pipes, property lines, and structures. Distances don't need to be exact, but the layout must be clear.
- *Legibility:* If you can't read your own map a week later, it's not good enough. Use a ruler for straight lines and write neatly.
- *Proportion:* Keep proportions reasonable. A 10-foot lateral shouldn't look the same length as a 100-foot main.

=== Map Symbols Reference

#table(
  columns: (auto, 1fr),
  table.header([*Symbol*], [*Description*]),
  [Solid line], [Successfully inspected],
  [Dotted line], [Located only (not inspected)],
  [Red line], [Unsuccessful / problem area],
  [Green], [Sewer lines],
  [Blue], [Storm lines],
  [Black], [Acceptable for all lines],
  [● (solid circle)], [Cleanout],
  [○ (hollow circle)], [Manhole],
  [□ (square)], [Catch basin],
  [⌐ (half-square)], [Cap],
  [△ (triangle)], [P-trap],
  [✕ (X)], [Obstruction],
)

#photo[Complete map example showing color coding, line types, symbols, and labels]

=== Mapping Workflow

*Working from provided maps:* Mark up the map as you inspect. Use solid lines for confirmed inspections, add notes for discrepancies, and clearly mark any segments you couldn't access.

*Exploring unknown systems:* Draw your map as you go. After each inspection, immediately add it to your map before moving to the next segment.

=== Map Troubleshooting

- *Discrepancies:* If your findings don't match the provided map, mark clearly and note in your log. The PM will determine next steps.
- *Running out of space:* Use a separate detail sheet with a clear reference (e.g., "See Detail A - 100 Block Main St").
- *Overlapping lines:* Use a small gap or bridge symbol to show which line passes over/under.
- *Major errors:* Contact your PM for a revised map or updated base maps from the client.

== Submitting Documentation

Submit your daily scan before leaving the worksite or switching projects.

=== What to Include

Each scan must contain (in this order):

+ Log sheets (all pages)
+ Map (all pages)
+ JSA (if required for project)

=== Scan Quality

Before scanning, verify:

- All pages captured (front and back if used)
- Text is readable
- Correct orientation
- No shadows or obstructions

=== Accepted Formats

- Single PDF or one or more images (JPG, PNG, WebP, HEIC). Phone camera photos are fine - the system handles conversion.
- 25 MB per file, 100 MB total per submission.

=== How to Submit

*Primary method — Web app:* Log in to your company's daily submission system and use the upload form. Select your project, work date, truck, and attach your file. The system handles file naming and storage — just fill in the fields and upload.

*Alternate method — Email:* Send your scan to `daily@example.com` with the following subject line format:

`DAILY_[Project]_[YYYYMMDD]_[Initials]`

Example: `DAILY_PM-911_20261001_TV`

- *Multiple operators:* Use `+` to separate initials (e.g., `DAILY_PM-911_20261001_TV+AB`).

If your email is rejected, you'll receive a reply explaining what was wrong. Fix the issue and resend.

The system sends a reminder if you haven't submitted by the cutoff time, and a late notice after. Don't wait for the reminder - submit as soon as you finish for the day.

These steps were written for #link("https://github.com/TylerVigario/pipetree")[Pipetree], a free, open-source system. If your company uses another, follow its steps in place of these.

=== Troubleshooting

#table(
  columns: (auto, 1fr),
  table.header([*Problem*], [*Solution*]),
  [No scanner], [Use phone camera - photos are accepted],
  [Email rejected], [Read the rejection reply for the specific error and resend],
  [Email won't send], [Save locally, retry when signal improves, text PM],
  [Submission not showing in the system], [Check subject line format - initials must match your account],
  [Forgot to submit], [Send immediately and text PM about late submission],
)

== Project Turn-In

When the project is complete or you're returning to the office:

+ *Videos:* Drop USB with project videos on PM's desk
+ *Job folder:* Return completed folder with all permits, maps, and logs

Keep videos organized by project on your USB. Label folders clearly (e.g., `PM-911_Videos`).

== Checklists

=== Per Inspection

- #checkbox() Log entry complete with result code
- #checkbox() Map updated to reflect what you inspected
- #checkbox() C/A attempts logged with times (if applicable)

=== End of Day

- #checkbox() Header on every log sheet (project, name, date)
- #checkbox() Scan log + map (+ JSA if required)
- #checkbox() Scan uploaded to your company's daily submission system or emailed to `daily@example.com`
- #checkbox() Video files backed up to USB
