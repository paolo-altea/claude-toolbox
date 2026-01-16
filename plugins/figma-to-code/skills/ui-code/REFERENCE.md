# Quick Reference

Lista rapida di variabili, mixin e valori disponibili nel progetto.

---

## Spacing

| Variabile | Valore | Pixel |
|-----------|--------|-------|
| `$spacing-xs` | 0.5rem | 8px |
| `$spacing-sm` | 1rem | 16px |
| `$spacing-md` | 2rem | 32px |
| `$spacing-rg` | 3rem | 48px |
| `$spacing-lg` | 4rem | 64px |
| `$spacing-xl` | 6rem | 96px |

---

## Font Sizes (Fluid)

| Variabile | Range | Uso tipico |
|-----------|-------|------------|
| `$size-step-0` | ~16-18px | Body text |
| `$size-step-1` | ~20-24px | CTA, large text |
| `$size-step-2` | ~25-32px | H3 |
| `$size-step-3` | ~31-43px | H2 |
| `$size-step-4` | ~39-57px | Large H1 |
| `$size-step-5` | ~49-76px | H1, hero |
| `$size-step-6` | ~61-101px | Display |

Tutti usano `clamp()` per scaling fluido.

---

## Breakpoints

| Mixin | Min-width | Device |
|-------|-----------|--------|
| `@include breakpoint-sm` | 640px | Tablet portrait |
| `@include breakpoint-md` | 768px | Tablet landscape |
| `@include breakpoint-lg` | 1024px | Desktop |
| `@include breakpoint-xl` | 1280px | Desktop large |

**Variabili raw:**
- `$breakpoint-sm: 640px`
- `$breakpoint-md: 768px`
- `$breakpoint-lg: 1024px`
- `$breakpoint-xl: 1280px`

---

## Layout

| Variabile | Valore | Uso |
|-----------|--------|-----|
| `$max-width-container` | 1440px | Container principale |
| `$max-width-text` | 850px | Blocchi testo (leggibilità) |
| `$max-width-text-wide` | 1200px | Testo ampio |
| `$max-width-text-narrow` | 480px | Testo stretto |

---

## Colors Base

| Variabile | Default | Note |
|-----------|---------|------|
| `$color-white` | #ffffff | |
| `$color-black` | #1a1a1a | |
| `$color-primary` | #1973BB | Da personalizzare |
| `$color-text` | #3C3C3C | Da personalizzare |

---

## CSS Custom Properties

Usa queste nei componenti per permettere override per sezione:

| Property | Uso |
|----------|-----|
| `var(--color-title)` | Colore titoli |
| `var(--color-text)` | Colore testo |
| `var(--color-accent)` | Colore accento (link, evidenziazioni) |
| `var(--color-accent-light)` | Accento più chiaro |
| `var(--color-cta-bg)` | Background CTA |
| `var(--color-cta-text)` | Testo CTA |
| `var(--color-bg)` | Background sezione |
| `var(--color-bg-alt)` | Background alternativo |

---

## Mixin disponibili

### Breakpoints
```scss
@include breakpoint-sm { }
@include breakpoint-md { }
@include breakpoint-lg { }
@include breakpoint-xl { }
```

### Container
```scss
@include container;
// Output: max-width + padding-inline: 5% + margin-inline: auto
```

### Visually Hidden
```scss
@include visually-hidden;
// Nasconde visivamente ma accessibile a screen reader
```

---

## JS Global Variables

| Variabile | Valori | Uso |
|-----------|--------|-----|
| `view` | `'small'`, `'medium'`, `'large'`, `'xlarge'` | Viewport corrente |
| `prefersReducedMotion` | `true` / `false` | Preferenza utente animazioni |

---

## GSAP Easing

| Contesto | Easing |
|----------|--------|
| Opening | `power2.out` |
| Closing | `power2.in` |
| Bounce | `back.out(1.7)` |
| Smooth | `power1.inOut` |

---

## Animation Durations

| Tipo | Durata |
|------|--------|
| UI micro-interactions | 0.2-0.3s |
| UI transitions | 0.3-0.5s |
| Scroll reveals | 0.5-0.8s |
| Page transitions | 0.8-1.2s |

---

## CDN Links

### Swiper (ultima versione)
```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css">
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
```

### GSAP + ScrollTrigger
```html
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/gsap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/ScrollTrigger.min.js"></script>
```

---

## Placeholder Images

```
https://placehold.co/[WIDTH]x[HEIGHT]
```

Esempi:
- Hero: `https://placehold.co/1920x800`
- Card: `https://placehold.co/400x300`
- Avatar: `https://placehold.co/100x100`
- Icon: `https://placehold.co/24x24`
