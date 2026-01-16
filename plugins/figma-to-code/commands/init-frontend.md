---
allowed-tools: Bash(mkdir:*), Bash(touch:*), Bash(ls:*), Read, Write, Edit
description: Inizializza la struttura cartelle per un progetto frontend (HTML/SCSS/JS)
---

## Struttura da Creare

Crea questa struttura ESATTA nella directory corrente:

```
./
├── css/              # CSS compilato
├── images/           # Immagini
├── js/               # JavaScript
├── scss/             # SCSS sorgenti
│   ├── abstracts/    # _variables.scss, _mixins.scss
│   ├── base/         # _reset.scss, _base.scss
│   ├── blocks/       # header, footer, nav, section, pre-footer, hero
│   └── components/   # form, video, tab, button, card, slider
└── template.html
```

## Your Task

1. Crea tutte le cartelle con `mkdir -p`
2. Crea `scss/main.scss` con questo contenuto:

```scss
// ============================================
// Main SCSS - Entry point
// ============================================

// Abstracts (variables, mixins) - importati con namespace globale
@use 'abstracts/variables' as *;
@use 'abstracts/mixins' as *;

// Base (reset, base styles)
@use 'base/reset';
@use 'base/base';

// Blocks (layout structures) - aggiungere quando necessario
// @use 'blocks/header';
// @use 'blocks/footer';
// @use 'blocks/section';

// Components (reusable UI) - aggiungere quando necessario
// @use 'components/button';
// @use 'components/card';
```

3. Crea `scss/base/_reset.scss` con questo contenuto:

```scss
/* Box sizing rules */
*,
*::before,
*::after {
  box-sizing: border-box;
}

/* Remove default margin */
body,
h1,
h2,
h3,
h4,
p,
figure,
blockquote,
dl,
dd {
  margin: 0;
}

/* Remove list styles on ul, ol elements with a list role, which suggests default styling will be removed */
ul[role='list'],
ol[role='list'] {
  list-style: none;
}

/* Set core root defaults */
html:focus-within {
  scroll-behavior: smooth;
}

/* Set core body defaults */
body {
  min-height: 100vh;
  text-rendering: optimizeSpeed;
  line-height: 1.5;
}

/* A elements that don't have a class get default styles */
a:not([class]) {
  text-decoration-skip-ink: auto;
}

/* Make images easier to work with */
img,
picture {
  max-width: 100%;
  display: block;
}

/* Inherit fonts for inputs and buttons */
input,
button,
textarea,
select {
  font: inherit;
}

/* Remove all animations, transitions and smooth scroll for people that prefer not to see them */
@media (prefers-reduced-motion: reduce) {
  html:focus-within {
    scroll-behavior: auto;
  }

  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

4. Crea `scss/base/_base.scss` con questo contenuto:

```scss
@use '../abstracts/variables' as *;
@use '../abstracts/mixins' as *;

// ============================================
// Base styles
// ============================================

// Skip link (accessibilità)
.skip-link {
  @include visually-hidden;

  &:focus {
    position: fixed;
    top: 1rem;
    left: 1rem;
    z-index: 9999;
    padding: $spacing-sm;
    background: $color-black;
    color: $color-white;
    clip: auto;
    width: auto;
    height: auto;
  }
}

// Visually hidden utility class
.visually-hidden {
  @include visually-hidden;
}
```

5. Crea `scss/abstracts/_variables.scss` con questo contenuto:

```scss
// ============================================
// Variables
// ============================================

// Colors - Base (da personalizzare per progetto)
$color-white: #ffffff;
$color-black: #1a1a1a;
$color-primary: #1973BB;      // Colore principale - PERSONALIZZARE
$color-text: #3C3C3C;         // Colore testo - PERSONALIZZARE

// Spacing scale
$spacing-xs: 0.5rem;   // 8px
$spacing-sm: 1rem;     // 16px
$spacing-md: 2rem;     // 32px
$spacing-rg: 3rem;     // 48px
$spacing-lg: 4rem;     // 64px
$spacing-xl: 6rem;     // 96px

// Breakpoints (Tailwind values)
$breakpoint-sm: 640px;   // Tablet portrait
$breakpoint-md: 768px;   // Tablet landscape
$breakpoint-lg: 1024px;  // Desktop
$breakpoint-xl: 1280px;  // Desktop large

// Layout
$max-width-container: 1440px;
$max-width-text: 850px;
$max-width-text-wide: 1200px;
$max-width-text-narrow: 480px;

// Font sizes - Fluid scale con clamp()
$size-step-0: clamp(1rem, calc(0.96rem + 0.22vw), 1.13rem);       // ~16-18px (body)
$size-step-1: clamp(1.25rem, calc(1.16rem + 0.43vw), 1.5rem);     // ~20-24px (cta)
$size-step-2: clamp(1.56rem, calc(1.41rem + 0.76vw), 2rem);       // ~25-32px
$size-step-3: clamp(1.95rem, calc(1.71rem + 1.24vw), 2.66rem);    // ~31-43px (h2)
$size-step-4: clamp(2.44rem, calc(2.05rem + 1.93vw), 3.55rem);    // ~39-57px
$size-step-5: clamp(3.05rem, calc(2.46rem + 2.93vw), 4.73rem);    // ~49-76px (h1)
$size-step-6: clamp(3.81rem, calc(2.94rem + 4.37vw), 6.31rem);    // ~61-101px

// CSS Custom Properties (for dynamic theming)
// Usare queste variabili nei componenti per permettere override per sezione
:root {
  --color-title: #{$color-black};
  --color-text: #{$color-text};
  --color-accent: #{$color-primary};
  --color-accent-light: #{rgba($color-primary, 0.7)};
  --color-cta-bg: #{$color-primary};
  --color-cta-text: #{$color-white};
  --color-bg: #{$color-white};
  --color-bg-alt: #{rgba($color-primary, 0.1)};
}

// Esempio override per sezione scura:
// .section--dark {
//   --color-title: #{$color-white};
//   --color-text: #{$color-white};
//   --color-bg: #{$color-black};
// }
```

6. Crea `scss/abstracts/_mixins.scss` con questo contenuto:

```scss
@use 'variables' as *;

// ============================================
// Mixins - Solo essenziali
// ============================================

// Breakpoints (mobile-first)
@mixin breakpoint-sm {
  @media (min-width: $breakpoint-sm) { @content; }
}

@mixin breakpoint-md {
  @media (min-width: $breakpoint-md) { @content; }
}

@mixin breakpoint-lg {
  @media (min-width: $breakpoint-lg) { @content; }
}

@mixin breakpoint-xl {
  @media (min-width: $breakpoint-xl) { @content; }
}

// Layout container
@mixin container {
  max-width: $max-width-container;
  padding-inline: 5%;
  margin-inline: auto;
}

// Visually hidden (accessibilità)
@mixin visually-hidden {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip: rect(0, 0, 0, 0);
  white-space: nowrap;
  border: 0;
}
```

7. Crea `js/main.js` con questo contenuto:

```javascript
// ============================================
// Main JS
// ============================================

// Media Query Handler
let view;
const screen = {
    small: null,
    medium: window.matchMedia('(min-width: 640px)'),
    large: window.matchMedia('(min-width: 1024px)'),
    xlarge: window.matchMedia('(min-width: 1280px)')
};

for (let [scr, mq] of Object.entries(screen)) {
    if (mq) mq.addEventListener('change', mqHandler);
}

function mqHandler() {
    let size = null;
    for (let [scr, mq] of Object.entries(screen)) {
        if (!mq || mq.matches) size = scr;
    }
    view = size;
}

mqHandler();

// Reduced motion preference
const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

// ============================================
// Components - aggiungere funzioni qui
// ============================================

// function componentName() {
//     const elements = document.querySelectorAll('.selector');
//     if (!elements.length) return;
//     // ...
// }

// ============================================
// Init
// ============================================

document.addEventListener("DOMContentLoaded", () => {
    // gsap.registerPlugin(ScrollTrigger);

    // componentName();
});
```

8. Crea `template.html` con il contenuto sotto, ma **prima verifica le ultime versioni stabili** delle librerie su jsdelivr.com:
   - Swiper: https://www.jsdelivr.com/package/npm/swiper
   - GSAP: https://www.jsdelivr.com/package/npm/gsap

   Sostituisci i numeri di versione nel template con le ultime versioni trovate.

```html
<!doctype html>
<html lang="it">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="">
    <meta name="robots" content="">
    <title></title>

    <link rel="canonical" href="">

    <!-- Favicon -->
    <link href="/favicon.ico" rel="icon" sizes="32x32">
    <link href="/icon.svg" rel="icon" type="image/svg+xml">
    <link href="/apple-touch-icon.png" rel="apple-touch-icon">

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <!-- <link href="https://fonts.googleapis.com/css2?family=FONT_NAME&display=swap" rel="stylesheet"> -->

    <!-- External CSS (uncomment when needed) -->
    <!-- <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@VERSION/swiper-bundle.min.css"> -->

    <!-- CSS -->
    <link href="/css/main.css" rel="stylesheet">
</head>
<body class="page--home">
    <a href="#main-content" class="skip-link">Salta al contenuto</a>

    <header class="header">
    </header>

    <main class="content" id="main-content">
    </main>

    <footer class="footer">
    </footer>

    <!-- External libraries (uncomment when needed) -->
    <!-- <script src="https://cdn.jsdelivr.net/npm/swiper@VERSION/swiper-bundle.min.js"></script> -->
    <!-- <script src="https://cdn.jsdelivr.net/npm/gsap@VERSION/dist/gsap.min.js"></script> -->
    <!-- <script src="https://cdn.jsdelivr.net/npm/gsap@VERSION/dist/ScrollTrigger.min.js"></script> -->

    <!-- Custom JS -->
    <script src="/js/main.js"></script>
</body>
</html>
```

9. Mostra la struttura creata con `ls -R`

NON usare mai: `assets/`, `styles/`, `layouts/`, `pages/`, `dist/`

## Aggiornamento CLAUDE.md del Progetto

Dopo aver creato la struttura, verifica il file `.claude/CLAUDE.md` del progetto:

### Procedura

1. **Crea la cartella** se non esiste: `mkdir -p .claude`

2. **Leggi il file** `.claude/CLAUDE.md` (se esiste)

3. **Verifica se esistono già informazioni** su:
   - Struttura cartelle frontend (css/, scss/, js/, images/)
   - Convenzioni di naming (blocks/, components/)
   - Variabili SCSS ($spacing-*, $size-step-*, $color-*)
   - CSS Custom Properties

4. **Decidi cosa fare**:
   - **Il progetto ha già queste informazioni** → NON modificare il file. Le impostazioni di progetto hanno sempre precedenza.
   - **Il progetto NON ha queste informazioni** → Aggiungi la sezione sotto alla fine del file

### Se NON hai modificato il file

Mostra un riepilogo:
```
Il progetto ha già configurazioni frontend in .claude/CLAUDE.md.
Impostazioni trovate:
- [elenca le convenzioni/strutture già definite]
```

### Sezione da inserire (solo se mancante)

```markdown
## Struttura Frontend

⚠️ **STRUTTURA OBBLIGATORIA** - Non usare alternative

```
project/
├── css/              # CSS compilato - SEMPRE nella root
├── images/           # Immagini - SEMPRE nella root
├── js/               # JavaScript - SEMPRE nella root
├── scss/             # SCSS sorgenti - SEMPRE nella root
│   ├── main.scss     # Entry point
│   ├── abstracts/    # _variables.scss, _mixins.scss
│   ├── base/         # _reset.scss, _base.scss
│   ├── blocks/       # Layout: header, footer, nav, section, pre-footer, hero
│   └── components/   # UI riutilizzabili: form, video, tab, button, card, slider
└── template.html
```

### Regole
- ❌ **VIETATO**: `assets/`, `styles/`, `layouts/`, `pages/`, `dist/`
- ✅ `blocks/` per strutture di layout (header, footer, nav, sezioni)
- ✅ `components/` per elementi UI riutilizzabili (form, button, card)

### Font Sizes
Usa le variabili `$size-step-X` per i font-size:
- `$size-step-0` → body (~16-18px)
- `$size-step-1` → cta (~20-24px)
- `$size-step-2` → h3 (~25-32px)
- `$size-step-3` → h2 (~31-43px)
- `$size-step-5` → h1 (~49-76px)

### Spacing
Usa le variabili `$spacing-X` per padding/margin:
- `$spacing-xs` → 0.5rem (8px)
- `$spacing-sm` → 1rem (16px)
- `$spacing-md` → 2rem (32px)
- `$spacing-rg` → 3rem (48px)
- `$spacing-lg` → 4rem (64px)
- `$spacing-xl` → 6rem (96px)

### CSS Custom Properties (per cambio colori sezione)
Usa `var(--nome)` nei componenti per permettere override per sezione:
- `--color-title` → colore titoli
- `--color-text` → colore testo
- `--color-accent` → colore accento
- `--color-cta-bg` / `--color-cta-text` → colori CTA
- `--color-bg` / `--color-bg-alt` → sfondi

⚠️ **Se il design richiede valori molto diversi dalle variabili disponibili, AVVISA l'utente prima di procedere.**
```

Esegui tutti i comandi necessari in un'unica risposta.
