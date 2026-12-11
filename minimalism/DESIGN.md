---
name: Lavender Wedding Invitation
description: Lavender paper, illustrated cats, and a folding envelope lead into the wedding details.
colors:
  ink: "#463457"
  accent: "#604580"
  velvet: "#604779"
  violet: "#71538e"
  light: "#f5eef7"
  paper: "#fcf9f7"
  line: "#cbbbd5"
  cream: "#f4ece4"
  gold: "#b0894a"
typography:
  display:
    fontFamily: "Bodoni MT, Iowan Old Style, Georgia, serif"
    fontSize: "clamp(36px,10.5vw,45px)"
    fontWeight: 400
    lineHeight: 1.04
  heading:
    fontFamily: "Bodoni MT, Iowan Old Style, Georgia, serif"
    fontSize: "20px"
    fontWeight: 700
    letterSpacing: ".03em"
  body:
    fontFamily: "system-ui, sans-serif"
    fontSize: "1rem"
    lineHeight: 1.6
  label:
    fontFamily: "system-ui, sans-serif"
    fontSize: ".875rem"
components:
  primary-action:
    backgroundColor: "{colors.accent}"
    textColor: "#ffffff"
    rounded: "999px"
    padding: ".55rem 1.4rem"
---

# Lavender Wedding Invitation

## Overview

The invitation opens like a piece of stationery. Watercolour lavender clusters (public-domain botanical art in `flowers/`, graded toward lilac) frame the cover and hero. Two replaceable, overlapping photo prints sit inside the envelope. The original cat pair appears in the seal, fallback envelope illustrations, and placeholder gallery.

## Colors

Ink plum (#463457) fills the information cards with cream text; the page is grained lavender paper. Gold marks ornaments and gift sparkles. Violet carries controls.

## Typography

Use the high-contrast serif for names and small uppercase section titles (20px, bold, 0.03em tracking) and the system family for prose, form fields, and controls.

## Layout

The invitation is a single 480px column (900px from 768px) following the Minimalism reference's proportions: a "Save the date" header, the 283:328 envelope, then ceremony, gallery, reception, venues, dress code, schedule, guestbook, and gift sections. Info cards span 88% (max 420px, 560px on wide screens) with 10-13px corners, and lavender clusters float at their edges.

## Elevation & Depth

The cover and envelope cast soft downward shadows. The flap unfolds before the two prints clear the envelope in succession; the static state shows both prints already in place. After opening, the prints float vertically by eight pixels on 6.5s and 7s cycles. The envelope follows a 283:328 frame with the pocket starting 42.7% down. Lavender clusters float 8px on 5-6.5s cycles; stars and petals drift on the cover and hero. The gallery is a 3D coverflow with 1.1s transitions. The schedule line draws in on first view. The gift box bobs and sparkles; on hover or focus it pops while confetti and decorations fly up. Motion pauses offscreen, behind dialogs, or when the tab is hidden, and respects reduced-motion settings without adding visible controls.

## Components

Information cards, a 3D coverflow gallery with a full-screen thumbnail viewer, a heart-marked calendar, a timeline with line icons, a white guestbook card with a wish-suggestion button, an animated gift box that opens a bottom-sheet dialog, and a spinning music disc shown only when music is configured.

## Do's and Don'ts

- **Do** keep the opening sequence focused on the envelope.
- **Don't** reuse the reference's art, photos, branding, or music.
