---
name: SnapPose AI Design System
colors:
  surface: '#f7f9ff'
  surface-dim: '#cfdbeb'
  surface-bright: '#f7f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#edf4ff'
  surface-container: '#e3efff'
  surface-container-high: '#dde9f9'
  surface-container-highest: '#d7e4f3'
  on-surface: '#111d28'
  on-surface-variant: '#59413d'
  inverse-surface: '#26323d'
  inverse-on-surface: '#e8f2ff'
  outline: '#8d716c'
  outline-variant: '#e1bfba'
  surface-tint: '#ae3123'
  primary: '#ae3123'
  on-primary: '#ffffff'
  primary-container: '#ff6b57'
  on-primary-container: '#6c0000'
  inverse-primary: '#ffb4a8'
  secondary: '#51606f'
  on-secondary: '#ffffff'
  secondary-container: '#d2e1f3'
  on-secondary-container: '#556473'
  tertiary: '#006c4f'
  on-tertiary: '#ffffff'
  tertiary-container: '#24ae84'
  on-tertiary-container: '#003a29'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdad4'
  primary-fixed-dim: '#ffb4a8'
  on-primary-fixed: '#410000'
  on-primary-fixed-variant: '#8c170e'
  secondary-fixed: '#d5e4f6'
  secondary-fixed-dim: '#b9c8d9'
  on-secondary-fixed: '#0e1d29'
  on-secondary-fixed-variant: '#3a4856'
  tertiary-fixed: '#7df9c9'
  tertiary-fixed-dim: '#5fdcae'
  on-tertiary-fixed: '#002116'
  on-tertiary-fixed-variant: '#00513b'
  background: '#f7f9ff'
  on-background: '#111d28'
  surface-variant: '#d7e4f3'
typography:
  display-lg:
    fontFamily: Newsreader
    fontSize: 40px
    fontWeight: '400'
    lineHeight: 48px
  display-lg-mobile:
    fontFamily: Newsreader
    fontSize: 32px
    fontWeight: '400'
    lineHeight: 40px
  headline-lg:
    fontFamily: Newsreader
    fontSize: 28px
    fontWeight: '400'
    lineHeight: 36px
  headline-md:
    fontFamily: Newsreader
    fontSize: 22px
    fontWeight: '500'
    lineHeight: 30px
  headline-sm:
    fontFamily: Newsreader
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  title-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-md:
    fontFamily: Inter
    fontSize: 13px
    fontWeight: '500'
    lineHeight: 18px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 14px
    letterSpacing: 0.04em
  annotation-script:
    fontFamily: Caveat
    fontSize: 18px
    fontWeight: '500'
    lineHeight: 22px
  annotation-md:
    fontFamily: Caveat
    fontSize: 20px
    fontWeight: '500'
    lineHeight: 24px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 1rem
  gutter-tablet: 1.5rem
  gutter-desktop: 2rem
  margin: 1rem
  margin-tablet: 2rem
  margin-desktop: 3rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.5rem
  space-xl: 2.5rem
---

# SnapPose AI — Design System

Extracted from Stitch design systems and screens:
- **SnapPose AI Onboarding Screens** (`projects/11714483897831439534`) — *Luminous Aperture*
- **SnapPose AI Mobile Design System** (`projects/12430595304382025443`) — *Editorial Studio Camera*
- **SnapPose AI Assistant App** (`projects/14190213922329977379`) — *Dark Glassmorphism / Studio AI*

---

## 1. Brand & Aesthetic Philosophy

SnapPose AI fuses the quiet discipline of classic photography ateliers and editorial art direction with smart, responsive machine vision assistance.

- **Editorial Poise & Tactility**: Clean paper tones, airy negative space, and refined typography evoke contact sheets and art-book monographs rather than noisy, gamified camera apps.
- **Visual Restraint**: No harsh neon glows or heavy skeuomorphism in the primary experience. Interfaces are matte, crisp, and architectural, using a singularly decisive pop of **warm coral/terracotta** to guide capture and primary actions.
- **Human-Centric Guidance**: AI pose recommendations are delivered like an art director's notes on a photoshoot using hand-drawn callouts and clean wireframe joint guides.

---

## 2. Color Palette

### 2.1 Primary Editorial Palette (Light Mode - Default)

| Token Name | Hex Code | Preview | Purpose / Usage |
| :--- | :--- | :---: | :--- |
| `primary` | `#AE3123` | ![#AE3123](https://via.placeholder.com/16/AE3123/000000?text=+) | Primary brand crimson / high-emphasis elements |
| `primary-container` | `#FF6B57` | ![#FF6B57](https://via.placeholder.com/16/FF6B57/000000?text=+) | Capture shutter trigger disc, hero action highlights |
| `on-primary` | `#FFFFFF` | ![#FFFFFF](https://via.placeholder.com/16/FFFFFF/000000?text=+) | Text and icons on primary fills |
| `on-primary-container` | `#6C0000` | ![#6C0000](https://via.placeholder.com/16/6C0000/000000?text=+) | Contrast text on coral containers |
| `background` | `#F7F9FF` | ![#F7F9FF](https://via.placeholder.com/16/F7F9FF/000000?text=+) | Main canvas wash (soft cool mist) |
| `surface` | `#F7F9FF` | ![#F7F9FF](https://via.placeholder.com/16/F7F9FF/000000?text=+) | Default surface level |
| `surface-container-lowest` | `#FFFFFF` | ![#FFFFFF](https://via.placeholder.com/16/FFFFFF/000000?text=+) | Pure white cards, modal plates, sheet backgrounds |
| `surface-container` | `#E3EFFF` | ![#E3EFFF](https://via.placeholder.com/16/E3EFFF/000000?text=+) | Segmented control wells, input field backings |
| `surface-container-high` | `#DDE9F9` | ![#DDE9F9](https://via.placeholder.com/16/DDE9F9/000000?text=+) | Elevated cards and floating controls |
| `on-surface` | `#111D28` | ![#111D28](https://via.placeholder.com/16/111D28/000000?text=+) | Deep ink-blue text for headers and primary reading |
| `on-surface-variant` | `#59413D` | ![#59413D](https://via.placeholder.com/16/59413D/000000?text=+) | Secondary text, camera metadata, disabled labels |
| `outline` | `#8D716C` | ![#8D716C](https://via.placeholder.com/16/8D716C/000000?text=+) | Standard component borders and focus strokes |
| `outline-variant` | `#E1BFBA` | ![#E1BFBA](https://via.placeholder.com/16/E1BFBA/000000?text=+) | Subtle hairline 1px dividers and card boundaries |

### 2.2 Secondary & Validation Accents

| Token Name | Hex Code | Purpose |
| :--- | :--- | :--- |
| `secondary` | `#51606F` | Slate blue for secondary actions and utility controls |
| `secondary-container` | `#D2E1F3` | Chip backgrounds and secondary state buttons |
| `tertiary` (Alignment Success) | `#006C4F` / `#2FB58A` | Verified pose angle, green alignment status indicator |
| `tertiary-container` | `#24AE84` | Alignment lock-in container fill |
| `caution` | `#F2A93B` / `#D9A03A` | Minor posture tilt, lighting warnings, transitional pose |
| `error` | `#BA1A1A` / `#D8455C` | Tracking lost, subject occlusion, destructive buttons |
| `error-container` | `#FFDAD6` | Error banner background |

### 2.3 Dark Glassmorphism Palette (AI / Night Camera Mode)

| Token Name | Hex Code / Value | Purpose |
| :--- | :--- | :--- |
| `canvas-dark` | `#0B0F1A` / `#0F131E` | Deep space navy canvas for camera darkroom and HUD |
| `card-dark` | `#131A2A` / `#1B1F2B` | Opaque dark container base |
| `frosted-glass` | `rgba(19, 26, 42, 0.70)` | Frosted overlays (`backdrop-filter: blur(20px)`) |
| `gradient-primary` | `#7C5CFF` → `#FF5CAA` | 135° kinetic violet-to-magenta for AI generation |
| `pose-lock-aqua` | `#3DE8C8` | Neon aqua mint for AR contour lines and locked-in joints |
| `text-dark-primary` | `#F4F6FB` / `#DFE2F2` | High-contrast white text on dark surfaces |
| `text-dark-secondary` | `#9AA3B5` / `#C9C4D8` | Muted silver metadata on dark surfaces |

---

## 3. Typography Hierarchy

The system pairs **Newsreader** (expressive editorial serif) with **Inter** (clean technical sans-serif) and **Caveat** (handwritten director script).

| Role Token | Font Family | Size | Weight | Line Height | Tracking | Application |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `display-lg` | Newsreader | 40px | 400 (Regular) | 48px | normal | Splash titles, marketing hero text |
| `display-lg-mobile` | Newsreader | 32px | 400 (Regular) | 40px | normal | Mobile hero screen titles |
| `headline-lg` | Newsreader | 28px | 400 (Regular) | 36px | -0.01em | Primary screen headers ("Profile", "Gallery") |
| `headline-md` | Newsreader | 22px | 500 (Medium) | 30px | -0.01em | Modal titles, category section headers |
| `headline-sm` | Newsreader | 18px | 600 (SemiBold) | 24px | normal | Card titles, pose pack headlines |
| `title-md` | Inter | 16px | 600 (SemiBold) | 24px | normal | Button labels, list headers, prominent tags |
| `body-lg` | Inter | 16px | 400 (Regular) | 24px | normal | Long-form reading, onboarding descriptions |
| `body-md` | Inter | 14px | 400 (Regular) | 20px | normal | Default body copy, form inputs, explanations |
| `body-sm` | Inter | 12px | 400 (Regular) | 16px | 0.01em | Auxiliary captions, timestamps, disclaimers |
| `label-lg` | Inter | 14px | 600 (SemiBold) | 20px | 0.01em | Form field labels, primary pill buttons |
| `label-md` | Inter | 13px | 500 (Medium) | 18px | 0.02em | Secondary buttons, tab item labels |
| `label-sm` | Inter | 11px | 600 (SemiBold) | 14px | 0.04em | Badges, camera telemetry tags, micro-labels |
| `annotation-md` | Caveat | 20px | 500 (Medium) | 24px | normal | Live viewfinder hints (*"Tilt chin down 5°"*) |
| `annotation-script`| Caveat | 18px | 500 (Medium) | 22px | normal | Secondary camera prompt hints |

> [!NOTE]
> In the alternative **AI Assistant App** theme, **Plus Jakarta Sans** replaces Newsreader and Inter across all headers (`700`/`600` weight) and body text (`400` weight).

---

## 4. Spacing, Grid & Layout

The spatial framework is rooted in an **8pt system** (`0.5rem` = 8px):

| Token Name | Rem Value | Pixel Value | Standard Usage |
| :--- | :--- | :--- | :--- |
| `space-xs` | `0.25rem` | **4px** | Micro spacing, icon offsets, indicator gaps |
| `space-sm` | `0.5rem` | **8px** | Cluster padding, telemetry tags, compact buttons |
| `space-md` | `1.0rem` | **16px** | Standard container padding, control gaps |
| `space-lg` | `1.5rem` | **24px** | Card margins, separation between thematic blocks |
| `space-xl` | `2.0rem` - `2.5rem` | **32px - 40px** | Major screen sections, floating shutter offset |
| `margin` (Mobile) | `1.0rem` - `1.25rem` | **16px - 20px** | Outer mobile viewport edge margins |
| `gutter` (Mobile) | `1.0rem` | **16px** | Inter-column gutters on mobile |
| `margin-tablet` | `2.0rem` | **32px** | Viewport padding on tablets |
| `gutter-tablet` | `1.5rem` | **24px** | Split-screen spacing on tablets |

### Layout Guidelines
- **Mobile Viewport (390×844)**: Camera viewfinder occupies the primary top viewport (4:3 or 16:9). Peripheral controls, pose carousels, and shutter decks anchor to the bottom 40% thumb zone.
- **Minimum Touch Target**: All clickable elements (shutter, lens selectors, filter chips, back buttons) enforce a strict minimum bounding box of **48×48px**.

---

## 5. Border Radii & Shapes

| Token Name | Value | Usage |
| :--- | :--- | :--- |
| `rounded-sm` | `0.25rem` (4px) | Selection checkboxes, indicator badges |
| `rounded-DEFAULT` | `0.5rem` (8px) | Small chips, settings list items |
| `rounded-md` | `0.75rem` (12px) | Text inputs, dropdown fields, photo thumbnails |
| `rounded-lg` | `1.0rem` (16px) | Pose cards, bottom sheet containers, dialogs |
| `rounded-xl` | `1.5rem` (24px) | Floating tool panels, drawer surfaces |
| `rounded-full` | `9999px` (Pill) | Shutter triggers, CTA buttons, filter pills, HUD badges |

---

## 6. Elevation & Depth

- **Resting Structural Layer (Flat)**: Cards and panels sit flat on canvas with crisp `1px solid #E1BFBA` or `#E1E8EE` borders without drop shadows.
- **Ambient Floating Occlusion (Cards & Sheets)**:
  ```css
  box-shadow: 0 4px 16px -2px rgba(20, 32, 43, 0.08), 0 1px 4px 0 rgba(20, 32, 43, 0.04);
  ```
- **HUD Overlays (Live Camera Viewport)**:
  - Opaque `#FFFFFF` or `rgba(20, 19, 17, 0.72)` dark plate with 1px hairline border (`rgba(243, 238, 230, 0.15)`).
  - Translucent heavy glass is avoided over live camera viewports to guarantee contrast against fluctuating scenes.

---

## 7. Core Component Specifications

### 7.1 Camera Shutter Button
- **Structure**: Concentric dual-ring design.
- **Outer Ring**: 80px diameter, 3px solid border in `#14202B` (or `#E1E8EE` with 4px gap).
- **Inner Shutter Disc**: 64px solid pill in coral `#FF6B57` (or Terracotta `#D9573B`).
- **Feedback**: Scale spring transition (`0.94` to `0.97`) on press with zero blur.
- **Pose Aligned State**: Outer ring shifts to glowing mint `#2FB58A` / `#3DE8C8` with a gentle breathing pulse.

### 7.2 Action Buttons
- **Primary Button**: Full pill radius (`9999px`), 48px - 52px height. Coral `#FF6B57` background with pure white `#FFFFFF` text in `label-lg` (`Inter 14px SemiBold`).
- **Secondary Button**: Full pill, `#FFFFFF` background with 1px border in `#E1E8EE`, text in `#14202B`.
- **Tertiary / Utility Button**: Borderless, `#5C6B7A` text with 8px horizontal padding.

### 7.3 Directorial Pose Hints
- Floating white pill over live viewport carrying a `Caveat 18px` script note in `#14202B`.
- Includes a leading 6px micro-status dot (switches to `#2FB58A` when target angle is matched).
- 1.5px solid guide line linking the hint callout directly to the targeted joint or silhouette outline.

### 7.4 Form Fields & Text Inputs
- Height: 44px - 48px, corner radius `12px` (`rounded-md`).
- Background: `#FFFFFF` or `#F7F9FF`, 1px border `#E1E8EE`.
- Focus state: Border transitions to `#14202B` (or `#7C5CFF`) without harsh glow rings.
- Placeholder text in `#59413D` / `#5C6B7A`.
