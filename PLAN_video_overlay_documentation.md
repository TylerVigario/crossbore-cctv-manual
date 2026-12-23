# Plan: Improve Video Overlay & Header Documentation

## Problem

Chapter 12 (Push Equipment) and Chapter 13 (Push Procedures) have fragmented and unclear documentation about video header requirements and observation coding. The current content:

1. **Ch 12** explains HOW to use the Text Writer and OSD (button functions) but defers to Ch 13 for WHAT to put in them
2. **Ch 13** has a brief "Video Overlay Requirements" section (lines 119-157) that's too thin:
   - Header format is listed but not explained well (why these fields matter, what happens if wrong)
   - "Coding Observations" mentions NASSCO codes but doesn't list any actual codes or examples
   - No visual examples of correct vs incorrect headers
   - No mention of common mistakes

Meanwhile, **Ch 7** (Documentation) covers paper log requirements but doesn't tie them explicitly to video overlay requirements.

## Goals

1. Operators should understand exactly what their video header must show
2. Operators should know which NASSCO observation codes to use and when
3. Clear examples of correct formatting (and common mistakes to avoid)
4. Consistency between paper log and video overlay requirements

## Proposed Changes

### Option A: Consolidate in Ch 13 (Recommended)

Expand the "Video Overlay Requirements" section in Ch 13 significantly:

1. **Header Format** - Expand with:
   - Visual examples (use `#photo[]` placeholders or ASCII mockups)
   - Explain WHY each field matters (audit trail, QA review, client deliverable)
   - Common mistakes table

2. **Observation Coding** - Add:
   - Table of common NASSCO observation codes used in cross bore work (TAP, RFM, DJL, etc.)
   - Example code + remark combinations
   - When to code vs when to just note in voice-over

3. **Matching Video to Paper** - Expand with:
   - Specific fields that must match
   - What to do when you find a mismatch

4. **Add to printables** - Quick reference card for common observation codes

### Option B: Create New Chapter

Create a dedicated "Video Documentation" chapter covering:

- Header requirements (mainline vs lateral format)
- OSD positioning and visibility
- Observation coding (full NASSCO code reference for cross bore work)
- Text writer workflow
- Common mistakes

This would consolidate related content from Ch 7, 12, and 13 but increases chapter count.

## Recommended Approach

**Option A** - Keep content in Ch 13 (Push Procedures) since video overlay is part of the inspection procedure. Expand that section significantly and add a printable reference card.

## Implementation Steps

1. [ ] Research NASSCO PACP/LACP codes relevant to cross bore inspection
2. [ ] Expand Ch 13 "Video Overlay Requirements" section with:
   - [ ] Header format examples (mainline and lateral)
   - [ ] Common NASSCO codes table with descriptions and examples
   - [ ] Common mistakes table
3. [ ] Add "Observation Codes" quick reference to printables
4. [ ] Review Ch 12 to ensure equipment instructions remain clear (button functions only)
5. [ ] Review Ch 7 to add explicit cross-reference to video overlay requirements
6. [ ] Add photos/diagrams showing correct header placement

## Files to Modify

- `manual/chapters/13_push_procedures.typ` - Major expansion
- `manual/chapters/printables.typ` - Add observation codes reference
- `manual/chapters/12_push_equipment.typ` - Minor cleanup if needed
- `manual/chapters/07_documentation.typ` - Add cross-reference

## Questions for Review

1. Do we have a specific list of NASSCO codes the company uses? Or should we document the most common ones?
2. Should the header format match a specific client template, or is the current format company standard?
3. Are there existing example videos/screenshots we could reference for the photo placeholders?
