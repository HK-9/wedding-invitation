---
name: Royal Purple Reception
description: A gilded plum cover with a two-cat crest and a lavender paper insert.
colors:
  night: "#201426"
  plum: "#34203d"
  gold: "#d7b783"
  cream: "#fcf0df"
  muted: "#deccdf"
  paper: "#f0e2f0"
  ink: "#321f39"
typography:
  display:
    fontFamily: "Palatino Linotype, Palatino, Georgia, serif"
    fontSize: "clamp(2.5rem, 7.7vw, 4.8rem)"
    fontWeight: 400
    lineHeight: 0.99
    letterSpacing: "-0.033em"
  body:
    fontFamily: "Georgia, serif"
    fontSize: "1rem"
    lineHeight: 1.6
  label:
    fontFamily: "system-ui, sans-serif"
    fontSize: "0.8rem"
components:
  button-primary:
    backgroundColor: "{colors.gold}"
    textColor: "{colors.night}"
    typography: "{typography.label}"
    height: "46px"
    padding: "0.62rem 1.12rem"
  button-primary-hover:
    backgroundColor: "{colors.cream}"
---

# Design System: Royal Purple Reception

## Overview

**Creative North Star: "A gilded invitation after dark"**

The invitation reads as two pieces of stationery: a patterned plum cover with an original cat crest, then a quiet lavender insert with the facts.

## Colors

Plum and night form the dark cover and surround. Antique gold is for ruling, ornaments, and the opening tab. Cream and mauve-tinted text sit on plum; the insert reverses to plum ink on lavender paper.

## Typography

Palatino leads names and titles; Georgia carries the invitation copy. Small system sans-serif labels distinguish event facts and controls from the formal invitation language.

## Layout

Both faces center within a 53rem maximum width. The names stack with a separate ampersand. The date and time share a ruled row, with the venue and address spanning the width below them.

## Elevation & Depth

Soft, downcast shadows lift the cover and insert off the night background. Inset rules and the cover's printed pattern define the surfaces.

## Shapes

The cover, insert, and opening tab have square corners. Curves belong to the cat crest, moon, and botanical ornaments.

## Components

- **Opening tab:** Gold at rest, cream on hover, with a visible cream keyboard outline.
- **Reception insert:** A lavender sheet with an inset rule and a plum definition list; secondary links use thin outlines.

## Do's and Don'ts

- **Do** give display type and the cat crest space in the center.
- **Don't** lay key text over the corner flowers or rely on ornamental graphics for event details.
