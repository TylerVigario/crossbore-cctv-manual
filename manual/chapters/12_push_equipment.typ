#import "../lib/functions.typ": photo, warning, caution, tip
#import "../lib/variables.typ": img_dir, photo-needed

= Push Equipment <ch-push-equip>

This chapter covers push camera equipment for lateral inspections, including the Vivax vCam-6 system and push reels. For locator operation and surface marking, see @ch-locating.

== Push Reels

#figure(
  photo-needed,
  caption: [The Vivax vCam-6: control module, reel and camera],
)

#figure(
  photo-needed,
  caption: [A push reel in its stainless steel cage],
)

Push reels are your most versatile inspection tool. You push the camera through the pipe with a flexible cable.

=== Quick Comparison

#table(
  columns: (auto, auto, auto),
  table.header([*Feature*], [*Standard Reel (Type-CP)*], [*Mini Reel (Type-MX)*]),
  [Cable length], [200 ft], [100 ft],
  [Camera heads], [D34 (34mm), D46 (46mm)], [D18 (18mm), D26 (26mm)],
  [Pipe range], [3" - 12"], [1.5" - 4"],
  [Best for], [Standard laterals], [Branches, small laterals, tight cleanouts],
)

=== Camera Heads

Both reels use interchangeable camera heads. Pick the right head for the pipe size. If the camera is too big, it can get stuck. If it's too small, you lose image quality and light.

*Standard Reel (Type-CP) Camera Heads:*

#table(
  columns: (auto, auto, auto, 1fr),
  table.header([*Camera*], [*Diameter*], [*Pipe Range*], [*Notes*]),
  [D46-HD], [46mm (1.8")], [4" - 12"], [Standard head, best image quality],
  [D34-HD], [34mm (1.3")], [3" - 6"], [Smaller pipes, tighter bends],
)

*Mini Reel (Type-MX) Camera Heads:*

#table(
  columns: (auto, auto, auto, 1fr),
  table.header([*Camera*], [*Diameter*], [*Pipe Range*], [*Notes*]),
  [D26-HD], [26mm (1")], [2" - 4"], [Standard mini head],
  [D18-HD], [18mm (0.7")], [1.5" - 2"], [Very tight pipes, small branches],
)

=== Skids

#photo[DIY skid made from pipe insulation or pool noodle wrapped around camera head]

The skid protects the lens, keeps the camera centered, and pushes water aside for better visibility in sags.

*Factory skids:* All camera heads ship with a standard skid installed. Additional skid types are available:

#table(
  columns: (auto, auto, 1fr),
  table.header([*Type*], [*Attachment*], [*Notes*]),
  [Standard], [Setscrew], [Ships installed on all camera heads],
  [Guide], [Clamp-around], [Available for all camera head sizes],
  [Clip-together], [Two-part snap], [Quick attachment/removal],
)

Factory skids work well for clean, dry pipes with consistent diameter.

*DIY skids:* Made from pipe insulation or pool noodles, sized to the pipe and attached with electrical tape. Advantages:

- *Compressible* - Squeezes through tight spots, protruding taps, and partial blockages where rigid skids get stuck
- *Water displacement* - Squishy material pushes water aside effectively in sags and standing water
- *Customizable* - Cut to any size for the specific pipe diameter
- *Cheap and replaceable* - Toss it when worn and make a new one

*Making a DIY skid:*

+ Select material: Pool noodle for larger pipes (3-4"), pipe insulation for smaller (1.5-2")
+ Cut a section slightly longer than the camera head
+ Slice lengthwise so it wraps around the camera
+ Wrap snugly and secure with electrical tape

#tip[Start with DIY skids in unknown conditions. Switch to factory skids only if the DIY skid is too bulky for the pipe or you need the rigidity for a specific situation.]

=== Setup

+ Position reel stand at comfortable working height near access point
+ Connect monitor/DVR and power on system
+ Clean camera lens and check lights before insertion
+ Zero footage counter at pipe entry point

=== Limitations

- Maximum run: 200' (large) / 100' (mini) - cable length is the limit
- Multiple 90-degree bends will stop progress (cable cannot push around sharp corners)
- Heavy flow can push camera back - may need flow control
- Cannot self-propel uphill in larger pipes - gravity works against you

== Camera Care

Your camera is the most critical and delicate piece of equipment. Camera heads cost thousands of dollars to replace and are easily damaged by carelessness. Proper care extends equipment life and ensures quality inspections.

=== Before Each Use

- Clean the lens with a soft, lint-free cloth
- Check camera housing for cracks or damage
- Verify all LED lights are functioning (dim or dead LEDs reduce visibility)
- Test video signal on monitor before inserting into pipe
- Check that sonde is transmitting (verify with locator)

#tip[The Type-MX LEDs automatically turn off after 5 minutes of no pushrod movement to conserve battery and reduce heat buildup.]

=== After Each Use

- Rinse camera head with clean water immediately - do not let sewage dry on lens
- Wipe cable with damp cloth or disinfectant wipe as you reel it in
- Apply Rain-X or anti-fog solution to lens (helps with visibility in wet pipes)
- Inspect cable for cuts, kinks, or exposed wiring
- Coil cable properly on reel - no tangles, twists, or figure-eights

#caution[Do not use bleach on the pushrod, spring assembly, or camera head - it degrades the pushrod jacket and internal cable. Do not use pressure washers on any part of the system.]

=== Cable Care

The cable is as important as the camera head:

- Avoid kinks: Kinks damage internal wiring and create weak spots
- No sharp bends: Route cable around obstacles, not over sharp edges
- Protect from vehicles: Never drive over or allow traffic on cable
- Watch for wear: Report any cable damage immediately - frayed cables can fail mid-inspection
- Do not use a damaged pushrod even if it appears to work - moisture will penetrate and cause eventual failure

=== Field Cleaning

Clean equipment throughout the day to maintain video quality and prevent buildup:

- Over the manhole (debris falls back in)
- Beside the manhole (spray debris into it after)
- At a homeowner's property with permission (use their outdoor spigot)
- Using the van's water supply

=== Deep Cleaning Schedule

Every 2-3 weeks:

+ Remove the skid from the camera head and wipe clean (inside and out)
+ Check that the cable guide roller moves freely
+ Pull all pushrod from the reel and push it back while wiping with a disinfectant wipe - feel for deep cuts, kinks, or scrapes as you go

=== Storage

- Store reels in truck where they won't shift or fall
- Protect camera heads from impact - use foam padding or protective cases
- Keep equipment dry - moisture can damage electronics
- Do not store equipment in vehicles during freezing temperatures overnight
- Keep rubber socket covers and plug caps in place on the control module when not in use

== Push Bucket

Keep your push bucket organized and stocked. It travels with the push equipment.

=== Tools

#table(
  columns: (auto, 1fr),
  table.header([*Item*], [*Notes*]),
  [Channel locks], [],
  [Hammer-proof straight slot screwdriver], [],
  [Small straight slot screwdriver], [],
  [Phillips screwdriver (large)], [],
  [Phillips screwdriver (small)], [],
  [Hammer], [],
)

=== Materials

#table(
  columns: (auto, 1fr),
  table.header([*Item*], [*Notes*]),
  [Pink string], [For string trick (see Ch 13)],
  [Electrical tape], [Skid attachment, repairs],
  [White paper towels], [],
  [Pool noodles (large and small)], [DIY skids],
  [Pipe insulation], [DIY skids for small pipes],
  [Rain-X cleaner], [Lens anti-fog],
  [Tiny whiteboard with dry-erase marker], [],
  [3" nails], [],
  [Pink whiskers], [Surface marking],
  [1.5" fluted masonry nails], [],
)

== vCam-6 Control Module

The vCam-6 control module records video, captures photos, and overlays job information onto your recordings.

=== Control Module Battery Care

The vCam-6 uses a lithium-ion battery. Extend its life with proper charging habits:

- Recharge when battery reaches 50% rather than fully discharging
- Charge to 80-90% for maximum battery lifespan
- Do not leave the charger plugged in after the battery is fully charged
- If storing for extended periods, keep battery at 50% charge

=== Starting and Stopping Recording

- Press the *Record* button (top panel) to start recording. The record icon flashes red and elapsed time appears on screen.
- Press *Record* again or press *Stop* to end and save the recording.
- Press *Pause* to temporarily stop recording (up to 30 minutes). Press *Pause* again to resume.

During recording, you can still use: camera LED controls, distance counter reset, text writer, JPEG capture, voice-over, and digital zoom (zoom is view-only and won't appear in the recording).

=== Adding Job Information (Text Writer)

The Text Writer overlays identifying text on your recordings. Use it to display the address, lateral ID, or other job details so anyone reviewing the video knows what they're looking at.

*Key functions:*

#table(
  columns: (auto, 1fr),
  table.header([*Key*], [*Function*]),
  [Ctrl + F3], [Turn text writer on/off (page number shows at bottom right when on)],
  [F3], [Change text color (white, black, yellow, green)],
  [F4], [Change text background (black, white, grey, none)],
  [F5], [Recall a saved page of text],
  [F6], [Save current page of text],
  [F7], [Delete current saved page],
  [F8], [Delete all saved pages],
  [F11], [Change font style],
  [ESC], [Clear text from screen],
)

*Workflow tip:* Save common text templates (address format, standard notes) to pages you can quickly recall with F5. This saves typing the same information repeatedly.

=== Saving and Recalling Text

Save common text templates (job name, address format) to pages you can quickly recall:

- *F6* saves the current page
- *F5* recalls a saved page
- Saved pages persist when you power off

At the start of each project, create a template with the job name filled in. Save it with F6. For each inspection, recall with F5, update only the address or segment, and you're ready.

For what information to include in your overlay (header format, observation coding), see @ch-push-proc.

=== On-Screen Display (OSD)

The OSD shows date, time, and footage counter on your recordings.

#table(
  columns: (auto, 1fr),
  table.header([*Key*], [*Function*]),
  [F2], [Toggle OSD position: bottom → top → off],
  [Ctrl + F2], [Change OSD text color (white, black, yellow, green)],
)

Keep the OSD visible during recording so footage location is always documented.

=== Capturing Photos

Press the *Picture* button (camera icon, top panel) to capture a JPEG image. Photos are saved to the default drive with the filename showing date and time.

You can capture photos during live inspection, during recording, or while playing back a recorded video.

=== Voice-Over

Add audio commentary to your recordings:

+ Press the *Microphone* button on the front panel (glows red when active)
+ Speak clearly toward the internal microphone (marked with mic icon on the unit)
+ Press the *Microphone* button again to turn off

Use voice-over to call out observations, footage locations, or anything that would help someone reviewing the video later.

=== Digital Zoom

Press the *Zoom* button to activate zoom. A red box appears on screen - use arrow keys to position it over the area you want to magnify, then press *Enter*. Press *Zoom* again (up to 3 times) to increase magnification.

#tip[Digital zoom is view-only. It helps you see details during inspection but does not appear in the recorded video.]

=== Resetting the Distance Counter

Press the distance reset button before entering each pipe segment. The footage counter should read 0.0 when you begin the inspection. Verify the correct reel type is selected in Setup → Reel Settings so the counter calculates accurately.

== Copying Videos to USB

Copy your videos to USB regularly throughout the day as backup.

+ Insert USB drive into the control module
+ Press *F10* (Menu) to open the File menu
+ Navigate to video files using arrow keys
+ Press *Enter* to select files (green checkmark appears)
+ Use *Tab* to select an entire page of files
+ Press right arrow → File Options → *Copy* or *Move*
+ Select USB destination and press *Enter*
+ Wait for progress bar to complete before removing drive

*USB Requirements:*

- Format: FAT32 or NTFS
- Maximum size: 128GB
- Must show as "removable disk" in Windows (not "local disk")
- Use quality brand-name drives to avoid corrupt files

#warning[Do not remove the USB during copy operations - this corrupts files.]

== When to Report Issues

#table(
  columns: (auto, auto),
  table.header([*Issue*], [*Report to PM*]),
  [Fuzzy, distorted, or flickering video], [Immediately],
  [Dead or dim LED lights], [Immediately],
  [Sonde not transmitting or weak signal], [Immediately],
  [Cable damage (cuts, kinks, exposed wires)], [Immediately],
  [Water intrusion into camera or controller], [Immediately - stop use],
)
