---
name: "KREC Light Whitish Ultra-Blur Frost"
description: "Official UI & Graphics Design System for Korea Residency and Education Center (KREC), built on 36px ultra-blur white frosted glassmorphism over soft ice-blue ambient waves."
---

## Overview

The **KREC Light Whitish Ultra-Blur Frost** design system embodies the clean, trustworthy, and futuristic brand identity of **Korea Residency and Education Center (KREC)**—an institution empowering Bangladeshi students from school to international level with AI & ICT skills and South Korean D-2/D-4 higher-education pathways.

The visual language is rooted in **Light Glassmorphism** (`36px` ultra-blur frost): pure white and soft-white canvases layered with flowing soft ice-blue and sky-mist ambient waves, topped by luminous, airy frosted glass panels (`#FFFFFF` at 45%–48% translucency and `#F1F5F9` at 34%–35% translucency) with crisp `1.5px` white specular borders.

### Mandatory Do's and Don'ts
- **Do** keep every glass card, navbar, search pill, filter button, and sidebar light and airy (`rgba(255, 255, 255, 0.48)` or `rgba(241, 245, 249, 0.35)` with `backdrop-filter: blur(36px)`).
- **Do** apply the `1.5px solid rgba(255, 255, 255, 0.85)` specular edge, `0 16px 40px -8px rgba(15, 23, 42, 0.14)` drop shadow, and `inset 0 1.5px 0 rgba(255, 255, 255, 0.95)` inner top highlight to floating glass panels.
- **Do** include the official KREC logo (`krec-logo-24fb5a.jpg`) in the header and subtle KREC brand marks where appropriate.
- **Don't** use any dark gray, charcoal, or black glass (`rgba(0,0,0,...)` or dark translucent overlays) anywhere in the UI.
- **Don't** overuse brand accent blues for large backgrounds; reserve `#0A58CA`, `#1D4ED8`, and `#0EA5E9` for subtle brand highlights, status badges, and primary calls to action.

## Colors

The palette pairs a crisp pure-white and soft-white base with flowing ice-blue ambient waves, deep-slate typography for high contrast on frosted glass, and KREC's signature blue accents.

- **Base Surfaces (`surface`, `surface-soft`, `surface-frosted`):** Pure White (`#FFFFFF`) and Soft White (`#F8FAFC`) form the primary canvas, while `#F1F5F9` (34%–35% opacity) and `#FFFFFF` (45%–48% opacity) form frosted glass surfaces.
- **Dynamic Backdrop Waves (`ice-blue`, `sky-mist`):** `#E0F2FE` and `#BAE6FD` create flowing light ribbons behind the white canvas so the 36px frosted glass translucency reads clearly.
- **Text & Icons (`on-surface`, `on-surface-variant`):** Deep Slate (`#0F172A`) for headlines and primary icons, and Body Slate (`#1E293B`) for readable body copy over translucent glass.
- **Brand Accents (`primary`, `royal-blue`, `sky-cyan`):** Primary Blue (`#0A58CA`), Royal Blue (`#1D4ED8`), and Sky Cyan (`#0EA5E9`) for primary CTAs, active indicators, status badges, and subtle highlights.

```yaml
colors:
  primary: "#0A58CA"
  on-primary: "#FFFFFF"
  primary-container: "#D9E2FF"
  on-primary-container: "#001945"
  royal-blue: "#1D4ED8"
  on-royal-blue: "#FFFFFF"
  sky-cyan: "#0EA5E9"
  on-sky-cyan: "#0F172A"
  ice-blue: "#E0F2FE"
  sky-mist: "#BAE6FD"
  surface: "#FFFFFF"
  surface-soft: "#F8FAFC"
  surface-frosted: "#F1F5F9"
  on-surface: "#0F172A"
  on-surface-variant: "#1E293B"
  muted: "#565E74"
  outline: "#CBD5E1"
  outline-variant: "#E2E8F0"
  success: "#15803D"
  on-success: "#FFFFFF"
  success-container: "#DCFCE7"
  on-success-container: "#14532D"
  warning: "#B45309"
  on-warning: "#FFFFFF"
  error: "#BA1A1A"
  on-error: "#FFFFFF"
```

## Typography

Clean, modern sans-serif typography ensures high legibility over translucent frosted glass. **Afacad Flux** drives geometric, authoritative headlines; **Radio Canada Big** handles functional body copy and UI controls with open counters; **Red Hat Mono** formats course codes, visa IDs, and hotline numbers.

```yaml
typography:
  display-lg:
    fontFamily: "Afacad Flux"
    fontSize: 48px
    fontWeight: 700
    lineHeight: 54px
    letterSpacing: -0.75px
  display-lg-mobile:
    fontFamily: "Afacad Flux"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: -0.5px
  headline-lg:
    fontFamily: "Afacad Flux"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 44px
    letterSpacing: -0.5px
  headline-lg-mobile:
    fontFamily: "Afacad Flux"
    fontSize: 26px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Afacad Flux"
    fontSize: 28px
    fontWeight: 600
    lineHeight: 34px
    letterSpacing: -0.25px
  title-lg:
    fontFamily: "Afacad Flux"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  title-md:
    fontFamily: "Radio Canada Big"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Radio Canada Big"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 26px
    letterSpacing: 0px
  body-md:
    fontFamily: "Radio Canada Big"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Radio Canada Big"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: "Radio Canada Big"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.2px
  mono-md:
    fontFamily: "Red Hat Mono"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
```

## Layout & Spacing

The desktop web layout uses a **Fixed-Max-Width 12-Column Grid** (`max-w-7xl`, `1280px`) centered over the full-bleed white and ice-blue wave canvas. On smaller viewports, it reflows cleanly to single-column stacks while preserving generous breathing room around floating glass cards. An 8px base spacing scale (with a 4px micro-step) keeps internal card padding distinct from section gaps.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 48px
  page-margin: 32px
```

## Elevation & Depth

Hierarchy is communicated through **Light Whitish Ultra-Blur Glassmorphism** rather than dark shadows or solid opaque boxes:

- **Ultra-Blur Frost (`36px`):** All navigation bars, floating search pills, filter buttons, hero cards, and program panels use `backdrop-filter: blur(36px) saturate(150%)` over `#FFFFFF` at `45%–48%` opacity or `#F1F5F9` at `34%–35%` opacity.
- **Specular Edge & Inner Top Highlight:** Every glass panel carries a `1.5px solid rgba(255, 255, 255, 0.85)` outer border and an `inset 0 1.5px 0 rgba(255, 255, 255, 0.95)` top highlight to convey light refraction and physical glass thickness.
- **Floating Drop Shadow:** A soft `#0F172A` shadow at `14%` opacity (`0 16px 40px -8px rgba(15, 23, 42, 0.14)`) lifts each glass panel above the white & ice-blue wave backdrop.

## Shapes

Generous, smooth corner radii reinforce the polished glass aesthetic: pill-shaped search bars, nav pills, and status badges (`9999px`) contrast with `24px`–`28px` rounded glass cards and `16px`–`20px` inner media frames.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 16px
  lg: 24px
  xl: 28px
  full: 9999px
```

## Motion & Micro-interaction

Motion is fluid and weightless, evoking light gliding across frosted glass. Interactive controls respond immediately, while cards elevate gently on hover using `transform` and `opacity` only—honoring `prefers-reduced-motion`.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 280ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 180ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone of voice:** Clear, trustworthy, and encouraging. Speaks directly to Bangladeshi students and parents exploring AI, ICT, and South Korean study pathways—confident without hype or buzzwords.
- **Capitalisation:** Title Case for navigation items, primary buttons, and card titles; Sentence case for descriptions, subtitles, and metadata.
- **Terminology:** Consistently use *D-2 / D-4 Student Visa*, *AI & ICT*, *Korean Language*, and *Korea Residency and Education Center (KREC)*.
- **Button & action labels:** Action-oriented verb phrases (*Enroll Online*, *Book Counseling*, *Explore Courses*, *Access Portal*).
- **Contact & identifiers:** Format hotline numbers cleanly (`01330-009565` or `01330009565`), percentages with `tabular-nums` (`98%`, `1,200+`), and South Korean visa categories with exact codes (`D-2`, `D-4`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Searchbar** → `@components/searchbar.html` — `searchbar-standard`, `searchbar-with-suggestions`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`
