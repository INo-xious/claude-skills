---
name: taste
description: "Design taste for UI work: avoid the signs of AI-generated design (purple gradients, glassmorphism, emoji icons, centered hero plus three feature cards, fade-in on everything) and make deliberate choices about type, color, spacing and hierarchy. Use when building or restyling a web page, landing page, dashboard, app screen or component, and when the user says the design looks generic, templated or 'AI-looking'."
---

# Taste

Generated UIs look alike because every choice defaults to the most common one. Make each choice on purpose, for this product and its users, and check the result on screen.

## 1. Decide before styling

Write these down in a few lines before touching CSS:

- **What it is and who uses it.** A marketing page sells; a dashboard is scanned all day; a settings screen is visited rarely. Density follows from this.
- **The one main action** on this screen.
- **The kind of product.** A developer tool, a bakery and a bank should not share a look.
- **Existing design system.** If the project has tokens, components or a brand, use them. Taste works inside a system; it doesn't replace one.

## 2. Signs of AI design to avoid

**Claude's own fallbacks**

Asked for a page with no direction, recent Claude models reach for these. Use one only when the brief calls for it:
- Cream or off-white background with a serif display face and a terracotta or amber accent.
- One italic accent word in a headline.
- Numbered "01 / 02 / 03" section labels.
- Small monospace labels above headings.
- Pill-shaped buttons and tags everywhere.

Avoiding one default tends to produce another. If the first result leans on a new one, name it and change it too.

**Color**
- Purple, violet or indigo-to-blue gradients as the default accent or background.
- Gradient text on headings.
- Neon glows, colored drop shadows, and "aurora" blurred blobs behind content.
- More than one accent color competing for attention.

**Type**
- One sans-serif at every size with weight as the only contrast. Use a real type scale with clear size steps.
- Huge hero headlines with tight tracking on every page regardless of content.
- Centered body text in long paragraphs.

**Layout**
- Centered hero, then a row of three feature cards with an icon, a title and two lines each, then testimonials, then a CTA band. If the content doesn't have three parallel features, don't make three cards.
- Everything in a card: cards inside cards, every section boxed with the same radius and shadow.
- Uniform large rounding (`rounded-2xl` everywhere) and soft shadows on everything.
- Marketing proportions in working tools: oversized headings and padding that push the data below the fold in a dashboard or table view.

**Decoration**
- Glassmorphism panels and frosted blur for no functional reason.
- Emoji used as icons or bullet points.
- Generic 3D blobs, abstract mesh illustrations and stock photos standing in for the actual product.
- Fade-in or slide-up animation on every section as it scrolls in; parallax, tilt and carousels.

**Content**
- Invented stats ("10x faster", "99.9% uptime"), fake logos, fake testimonials and placeholder names presented as real.
- Slogan copy: "Unlock the power of…", "Elevate your workflow", "Seamless, effortless, powerful". Run copy through `unslop`.

## 3. What to do instead

- **Hierarchy from size, weight and space**, not boxes and color. Most separation can come from whitespace and alignment alone.
- **A restrained palette:** neutrals for most of the surface, one accent for the main action and key states. Check text contrast meets WCAG AA.
- **One type pairing at most**, with a defined scale. A distinctive heading face is fine when it fits the product; system or neutral faces are fine for tools.
- **A grid and consistent edges.** Content aligns to shared left and right edges; spacing comes from one scale (for example 4 or 8 px steps).
- **Real content:** the actual product UI, real data shapes, real copy. Leave clearly marked slots for assets the user must supply instead of faking them.
- **Quiet interaction:** clear hover, focus-visible and pressed states; short transitions; respect `prefers-reduced-motion`. Motion only where it explains a change.
- **Density that fits the use:** compact tables and toolbars for tools, more air for pages read once.

## 4. Polish

Opus 5.6 keeps visual work simple unless asked for more. For a page people will judge by its look, such as a landing page, do a second pass once the structure is right: refine type, spacing, imagery and states. A tool or internal screen usually doesn't need it.

## 5. Check it on screen

Render it and look. Take screenshots at desktop (about 1440 px), tablet (about 768 px) and mobile (about 390 px) widths, using the browser tools or the project's `verify` skill. Check:

- the main action is obvious within a second;
- nothing overflows, overlaps or leaves an empty area where an image failed;
- keyboard focus is visible;
- the page would not be mistaken for a template if the logo were removed.

Fix what fails and look again before reporting. In the report, list the choices you made in step 1 and any assets the user needs to supply.

Informed by taste-skill (Leonxlnx, MIT) and gstack's design skills (Garry Tan, MIT); written independently.
