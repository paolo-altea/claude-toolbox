# SCSS Guidelines

Pattern e convenzioni per stili SCSS manutenibili e scalabili.

---

## Import System

Usa la sintassi moderna `@use` (NON `@import`).

### Struttura main.scss
```scss
// Abstracts (variables, mixins) - importati con namespace globale
@use 'abstracts/variables' as *;
@use 'abstracts/mixins' as *;

// Base
@use 'base/reset';
@use 'base/base';

// Blocks
@use 'blocks/header';
@use 'blocks/section';
// ...

// Components
@use 'components/button';
// ...
```

### In ogni file block/component
```scss
@use '../abstracts/variables' as *;
@use '../abstracts/mixins' as *;

.component {
    // styles
}
```

---

## BEM Methodology

### Pattern base
```scss
.card {
    // Block styles

    &__title {
        // .card__title
    }

    &__image {
        // .card__image
    }

    &--featured {
        // .card--featured
    }

    &__button {
        &--primary {
            // .card__button--primary
        }
    }
}
```

### Naming rules

**I nomi descrivono STILE/FUNZIONE, mai il contenuto testuale.**

❌ SBAGLIATO (basato sul contenuto):
```scss
.section--scopri-i-nostri-servizi
.card__buy-now-button
.hero--welcome-to-our-site
```

✅ CORRETTO (basato su stile/funzione):
```scss
.section--cards-grid
.section--services
.card__cta
.card__button--primary
.hero--centered
.hero--with-media
```

**Regola:** Se il testo nel design cambiasse, il nome della classe dovrebbe ancora avere senso.

---

## CSS Custom Properties (Theming)

Per permettere cambio colori per sezione, usa CSS custom properties nei componenti:

### Definizione in :root (in _variables.scss)
```scss
:root {
    --color-title: #{$color-black};
    --color-text: #{$color-text};
    --color-accent: #{$color-primary};
    --color-cta-bg: #{$color-primary};
    --color-cta-text: #{$color-white};
    --color-bg: #{$color-white};
    --color-bg-alt: #{rgba($color-primary, 0.1)};
}
```

### Utilizzo nei componenti
```scss
.section__title {
    color: var(--color-title);
}

.btn--primary {
    background: var(--color-cta-bg);
    color: var(--color-cta-text);
}
```

### Override per sezione
```scss
.section--dark {
    --color-title: #{$color-white};
    --color-text: #{$color-white};
    --color-bg: #{$color-black};
}
```

---

## Responsive (Mobile-first)

### Pattern base
```scss
.component {
    padding: $spacing-sm;  // Mobile default

    @include breakpoint-md {
        padding: $spacing-md;  // Tablet
    }

    @include breakpoint-lg {
        padding: $spacing-lg;  // Desktop
    }
}
```

### Breakpoint mixin usage
```scss
@include breakpoint-sm { }   // min-width: 640px
@include breakpoint-md { }   // min-width: 768px
@include breakpoint-lg { }   // min-width: 1024px
@include breakpoint-xl { }   // min-width: 1280px
```

---

## Layout

### Container
```scss
.section__inner {
    @include container;  // max-width + padding-inline + margin auto
}
```

### Max-width per testo
```scss
.section__text {
    max-width: $max-width-text;  // ~850px per leggibilità
}
```

---

## Focus & Accessibility

### Focus visible (keyboard only)
```scss
.btn {
    &:focus-visible {
        outline: 2px solid var(--color-accent);
        outline-offset: 2px;
    }
}
```

### Visually hidden
```scss
.visually-hidden {
    @include visually-hidden;
}
```

---

## Media & Aspect Ratio

### Container con aspect ratio fisso
```scss
.media-container {
    aspect-ratio: 16 / 9;

    img, video {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }
}
```

### Ratio comuni
```scss
.media--16x9 { aspect-ratio: 16 / 9; }
.media--4x3  { aspect-ratio: 4 / 3; }
.media--1x1  { aspect-ratio: 1 / 1; }
```

---

## Animations Policy

### CSS Transitions - solo per interazioni semplici
```scss
.button {
    transition: background-color 0.3s ease, transform 0.2s ease;

    &:hover {
        background-color: $color-primary;
        transform: scale(1.02);
    }
}
```

Usa CSS transitions per:
- Button hover states
- Link hover effects
- Focus states
- Color/opacity changes
- Simple transform on hover

### Animazioni complesse → JavaScript con GSAP

NON usare CSS `@keyframes` per:
- Scroll-triggered animations
- Staggered animations
- Timeline sequences
- Parallax effects

Delegare a GSAP (vedi JS.md).

---

## Best Practices

### DO
- ✅ Variabili per TUTTI i colori, spacing, typography
- ✅ Nesting massimo 2-3 livelli
- ✅ `&__` per elementi, `&--` per modifier
- ✅ Mobile-first: stili base per mobile
- ✅ Touch target minimo 44x44px per elementi interattivi

### DON'T
- ❌ Magic numbers (valori hardcoded)
- ❌ Descendant selectors (`.card h3`) - usa classi BEM
- ❌ Nesting oltre 3 livelli
- ❌ Creare mixin per singoli utilizzi
- ❌ `!important` (quasi mai necessario)

---

## Nuovo file block/component

Quando crei un nuovo file:

1. Crea in `scss/blocks/_nome.scss` o `scss/components/_nome.scss`
2. Aggiungi import in `main.scss`: `@use 'blocks/nome';`
3. Nel file, importa variables e mixins:

```scss
@use '../abstracts/variables' as *;
@use '../abstracts/mixins' as *;

.nome {
    // styles
}
```
