---
name: CareCompanion
colors:
  surface: '#fff8f8'
  surface-dim: '#e6d6d9'
  surface-bright: '#fff8f8'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#fff0f2'
  surface-container: '#faeaed'
  surface-container-high: '#f4e4e7'
  surface-container-highest: '#eedfe1'
  on-surface: '#21191c'
  on-surface-variant: '#534247'
  inverse-surface: '#372e30'
  inverse-on-surface: '#fdedf0'
  outline: '#867277'
  outline-variant: '#d8c1c6'
  surface-tint: '#964261'
  primary: '#964261'
  on-primary: '#ffffff'
  primary-container: '#f48fb1'
  on-primary-container: '#722544'
  inverse-primary: '#ffb0c9'
  secondary: '#006a63'
  on-secondary: '#ffffff'
  secondary-container: '#8bf1e6'
  on-secondary-container: '#006f67'
  tertiary: '#266b31'
  on-tertiary: '#ffffff'
  tertiary-container: '#77be79'
  on-tertiary-container: '#004d17'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffd9e2'
  primary-fixed-dim: '#ffb0c9'
  on-primary-fixed: '#3e001e'
  on-primary-fixed-variant: '#792b4a'
  secondary-fixed: '#8ef4e9'
  secondary-fixed-dim: '#71d7cd'
  on-secondary-fixed: '#00201d'
  on-secondary-fixed-variant: '#00504a'
  tertiary-fixed: '#aaf4aa'
  tertiary-fixed-dim: '#8fd790'
  on-tertiary-fixed: '#002106'
  on-tertiary-fixed-variant: '#04531b'
  background: '#fff8f8'
  on-background: '#21191c'
  surface-variant: '#eedfe1'
typography:
  h1:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  h2:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  body-lg:
    fontFamily: Manrope
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Manrope
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-caps:
    fontFamily: Manrope
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.5rem
  DEFAULT: 1rem
  md: 1.5rem
  lg: 2rem
  xl: 3rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 24px
  gutter: 16px
  section-gap: 40px
  element-gap: 12px
---

## Brand & Style

The design system is centered on "Compassionate Clarity." It aims to provide an emotionally supportive environment for users navigating healthcare and mental wellness. The brand personality is gentle, expert, and hyper-accessible, prioritizing the user's peace of mind above all else.

The visual style is a hybrid of **Apple-inspired Minimalism** and **Soft Neumorphism**. By combining the vast whitespace and structured clarity of modern health apps with the tactile, organic feel of soft shadows, the UI creates a "sanctuary" effect. Every element feels touchable and safe, removing the clinical coldness often associated with medical software. The aesthetic is defined by low cognitive load, high legibility, and a rhythmic use of soft, extruded surfaces that guide the user’s hand and eye.

## Colors

The palette is anchored by **Soft Pink**, symbolizing compassion and breast health awareness, and **Calm Teal**, representing mental clarity and professional trust. 

- **Primary (Soft Pink):** Used for key actions, progress indicators, and supportive messaging.
- **Secondary (Calm Teal):** Used for stability-focused elements, healthcare data, and navigation.
- **Backgrounds:** A heavy reliance on pure white for content areas, with a very light gray (#F8F9FA) used to define the "floor" of the neumorphic environment.
- **Interactive Accents:** Subtle gradients are applied to primary buttons and status cards to give them a soft, glowing presence rather than a flat, aggressive one.

## Typography

This design system utilizes **Plus Jakarta Sans** for headings to provide a friendly, modern, and slightly rounded geometric feel that aligns with the "20px+ corner" aesthetic. **Manrope** is used for body text and labels due to its exceptional legibility and balanced proportions, ensuring healthcare data is easy to digest.

Headings are intentionally large and approachable, using a "Direct Speak" hierarchy where the most important information is clear at a glance. Line heights are generous to prevent the UI from feeling cramped, maintaining the "spacious" requirement of the narrative.

## Layout & Spacing

The layout follows a **fluid grid** with strict safe-area margins. A 24px container padding is maintained across all mobile views to create a "breathable" frame around content. 

The spacing rhythm is intentionally loose. Elements are grouped using a proximity-based logic, with 40px gaps between major sections to prevent visual clutter. This "Generous Whitespace" philosophy is critical for users who may be experiencing stress or anxiety, as it allows the eye to rest and focus on one task at a time.

## Elevation & Depth

Depth in this design system is achieved through **Soft Neumorphism**. Surfaces do not "float" with traditional drop shadows; instead, they appear to be extruded from the background.

- **Light Source:** Shadows are calculated as if a light is coming from the top-left.
- **Shadow 1 (Dark):** A soft, diffused shadow (Blur: 20px, Opacity: 5%) using a slightly tinted version of the secondary background color.
- **Shadow 2 (Highlight):** A white inner or outer glow (Blur: 20px, Opacity: 100%) on the opposite side to create the "tactile" ridge.
- **Interactive Depth:** When a card is pressed, the extrusion reverses (inner shadow), providing immediate, satisfying haptic-style visual feedback.

## Shapes

The shape language is defined by extreme softness. A minimum radius of **20px** is applied to all cards and containers, while buttons and chips adopt a **full pill-shape** (32px+). 

These hyper-rounded corners serve two purposes: they remove "visual sharpness" (which can subconsciously trigger anxiety) and they align with the organic, human-centric nature of healthcare. There are no hard 90-degree angles in the primary user flow.

## Components

### Selection Cards
Large-format cards with high-contrast text. These use the soft neumorphic extrusion. Active states are indicated by a 2px Soft Pink border and a subtle internal glow.

### Pill Buttons
Primary buttons use the Soft Pink to Teal gradient with a drop shadow that matches the button's dominant hue. Labels are bold and centered. Secondary buttons use a "hollow" neumorphic style (a light inset shadow) to appear less demanding.

### Iconography
Icons utilize a 1.5pt stroke weight with rounded caps and joins. They are minimalist and never filled, except when used as an active state indicator in the bottom navigation bar.

### Notifications & Alerts
Alerts move away from "Warning Red." Instead, they use Soft Pink for urgent health reminders and Calm Teal for success states. They appear as "helpful toasts" that slide in with a gentle bounce, using a backdrop blur (Glassmorphism) to stay distinct from the content below.

### Progress Trackers
Soft, thick tracks with rounded ends. The progress fill uses the primary gradient to give a sense of "energy" and "movement" toward wellness goals.