---
name: Forge Fluid Tech
colors:
  surface: '#fbf8ff'
  surface-dim: '#dbd9e1'
  surface-bright: '#fbf8ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f5f2fb'
  surface-container: '#efecf5'
  surface-container-high: '#eae7ef'
  surface-container-highest: '#e4e1ea'
  on-surface: '#1b1b21'
  on-surface-variant: '#454652'
  inverse-surface: '#303036'
  inverse-on-surface: '#f2eff8'
  outline: '#767683'
  outline-variant: '#c6c5d4'
  surface-tint: '#4c56af'
  primary: '#000666'
  on-primary: '#ffffff'
  primary-container: '#1a237e'
  on-primary-container: '#8690ee'
  inverse-primary: '#bdc2ff'
  secondary: '#0056c5'
  on-secondary: '#ffffff'
  secondary-container: '#0f6df3'
  on-secondary-container: '#fefcff'
  tertiary: '#380b00'
  on-tertiary: '#ffffff'
  tertiary-container: '#5c1800'
  on-tertiary-container: '#e17c5a'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#e0e0ff'
  primary-fixed-dim: '#bdc2ff'
  on-primary-fixed: '#000767'
  on-primary-fixed-variant: '#343d96'
  secondary-fixed: '#d9e2ff'
  secondary-fixed-dim: '#b0c6ff'
  on-secondary-fixed: '#001945'
  on-secondary-fixed-variant: '#00429b'
  tertiary-fixed: '#ffdbd0'
  tertiary-fixed-dim: '#ffb59d'
  on-tertiary-fixed: '#390c00'
  on-tertiary-fixed-variant: '#7b2e12'
  background: '#fbf8ff'
  on-background: '#1b1b21'
  surface-variant: '#e4e1ea'
  soft-cyan: '#00B0FF'
  background-main: '#F5F7FA'
  text-primary: '#1C1C1E'
  text-secondary: '#8E8E93'
  success-emerald: '#00C853'
  warning-amber: '#FFB300'
  error-coral: '#FF5252'
typography:
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
    letterSpacing: -0.02em
  headline-lg-mobile:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  subheading:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.01em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  margin-mobile: 1.25rem
  gutter-md: 1rem
  stack-gap: 0.75rem
  section-padding: 1.5rem
---

## Brand & Style

The design system is engineered for a professional app development consultancy, balancing technical precision with a "fresh-start" optimism. It targets tech-savvy entrepreneurs and enterprise clients who value structural integrity and modern aesthetics.

The visual style is a fusion of **Corporate Modern** and **Glassmorphism**. It takes the structured hierarchy of Material Design 3 and elevates it with vibrant gradients, isometric 2.5D illustrations, and subtle translucent layers. While the reference image uses organic and cultural motifs, this design system translates that premium "high-touch" feeling into the digital realm using geometric circuit patterns, clean linear accents, and high-quality isometric tech-art to signify craftsmanship in code.

The emotional goal is to evoke **Confidence, Innovation, and Clarity**.

## Colors

The palette is built on a "Deep Sea to Sky" logic. The primary **Deep Indigo** provides a stable, authoritative foundation for headers and splash screens. The **Vibrant Blue** and **Soft Cyan** act as the "active" energy of the system, used in gradients to guide the eye toward primary actions.

The **Light Gray background** ensures the UI feels airy and spacious, allowing the **Pure White** cards to pop with a high-perceived elevation. Semantic colors for success, warning, and error are saturated to remain legible against both white and indigo backgrounds.

**Gradient Strategy:**
- Primary Gradient: `#1A237E` (0%) to `#2979FF` (100%) at a 135-degree angle.
- Accent Gradient: `#2979FF` to `#00B0FF` for secondary interactive elements.

## Typography

This design system utilizes **Plus Jakarta Sans** for its contemporary, geometric proportions that feel more friendly than standard neo-grotesques like Inter. 

- **Headlines:** Use Bold weights with slight negative letter-spacing to create a "locked-in" professional look for screen titles and hero sections.
- **Body:** Standardized at 14px to maximize information density while maintaining legibility on mobile devices.
- **Captions/Labels:** Used for secondary metadata (deadlines, budget ranges) in a medium weight to ensure they don't disappear against light gray backgrounds.

## Layout & Spacing

The layout follows a **Fluid Grid** model optimized for mobile-first interactions. It relies on a consistent 4px/8px baseline grid to maintain a rhythmic vertical flow.

- **Margins:** A standard 20px (1.25rem) side margin ensures content does not feel cramped against the bezel.
- **Containers:** White cards utilize a 16px internal padding for standard content and 20px for hero banners.
- **Breakpoints:** The system scales from Mobile (360px+) to Tablet (768px+). On tablets, the single-column list view transitions into a 2-column masonry grid for order cards to utilize the increased horizontal real estate.

## Elevation & Depth

Hierarchy is established through **Tonal Layering** and **Ambient Shadows**. 

1.  **Base Layer:** Light Gray (#F5F7FA) background.
2.  **Surface Layer:** White (#FFFFFF) cards.
3.  **Shadow Character:** Shadows are extra-diffused and tinted with a hint of the Primary Indigo (e.g., `rgba(26, 35, 126, 0.08)`) rather than pure black. This creates a "glow" effect rather than a heavy "drop" effect, keeping the UI feeling light.
4.  **Interactive Depth:** Buttons and active cards use a slightly more aggressive shadow (Elevation 4) to signify "tappability."

## Shapes

The design system uses a **Rounded** shape language to feel approachable and modern.

- **Main Cards:** 16px to 20px radius. Use 20px for large hero banners and 16px for standard list items.
- **Input Fields:** 12px radius to balance the "pill" buttons with the "sharp" text, creating a distinct visual distinction between data entry and primary action.
- **Interactive Elements:** Buttons are strictly pill-shaped (full radius) to provide a clear target for thumb interactions.
- **Progress Bars:** Fully rounded tracks and indicators to maintain the fluid, organic tech aesthetic.

## Components

### Buttons
- **Primary:** Full-width, pill-shaped, using the Primary-to-Accent Indigo gradient. White text, SemiBold.
- **Secondary/Outlined:** White background, Indigo border (1.5px), Indigo text. Use for "Back" or "Cancel" actions.

### Cards
- **Structure:** White background, 16px radius, subtle Indigo-tinted shadow.
- **Content:** Information is grouped by icons in 40x40px rounded containers (12px radius) with a 10% opacity tint of the icon color.

### Input Fields
- **Default:** 12px radius, light gray border, floating label that shrinks into the top border when active.
- **Active State:** Border transitions to Vibrant Blue (#2979FF) with a 2px stroke.

### Chips & Badges
- **Status Badges:** Small pill shapes with 10% background opacity of the status color (e.g., 10% Green for "Done") and 100% opacity text.
- **Filter Chips:** Indigo background for active, light gray for inactive.

### Bottom Navigation
- **Style:** Pure white background with a subtle top border. Icons use **Material Design 3 Outlined** for inactive states and **Filled** with the Primary Indigo for the active state. Label text follows the same color logic.