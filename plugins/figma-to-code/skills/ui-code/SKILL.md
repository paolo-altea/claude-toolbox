---
name: ui-code
description: |
  Usa questa skill AUTOMATICAMENTE quando l'utente:
  - Chiede di scrivere HTML, SCSS, CSS o JavaScript
  - Lavora su layout, componenti UI, styling
  - Menziona BEM, responsive, accessibilità
  - Chiede di creare/modificare template, sezioni, componenti
  NON usare per: conversione da Figma (usa figma-to-code)
---

# UI Code Standards

Linee guida per scrivere codice frontend HTML, SCSS e JS pulito, accessibile e manutenibile.

---

## Principi fondamentali

### 1. Semantic First
- HTML descrive il contenuto, non l'aspetto
- Usa tag semantici: `<header>`, `<main>`, `<nav>`, `<section>`, `<article>`, `<footer>`
- Le classi descrivono funzione/stile, MAI il contenuto testuale

### 2. Accessibilità sempre
- Skip link come primo elemento
- Focus visibile per navigazione keyboard
- ARIA attributes dove necessario
- Rispetta `prefers-reduced-motion`

### 3. Mobile-first
- Stili base per mobile
- Breakpoint per schermi più grandi
- Touch target minimo 44x44px

### 4. Manutenibilità
- BEM per naming CSS
- Variabili per tutti i valori ripetuti
- Nesting SCSS max 3 livelli
- JS solo quando necessario

---

## File disponibili

Carica i file in base a cosa devi fare:

| Task | File da leggere |
|------|-----------------|
| Generare markup HTML | `HTML.md` (in questa cartella) |
| Scrivere stili SCSS | `SCSS.md` (in questa cartella) |
| Aggiungere interattività JS | `JS.md` (in questa cartella) |
| Cercare variabili/mixin | `REFERENCE.md` (in questa cartella) |

### Quando caricare cosa

```
Struttura pagina, sezioni, form → HTML.md
Styling, layout, responsive    → SCSS.md
Animazioni, slider, toggle     → JS.md
"Qual è la variabile per..."   → REFERENCE.md
```

---

## Quick rules

### BEM Naming
```
.block
.block__element
.block--modifier
.block__element--modifier
```

I nomi descrivono STILE/FUNZIONE, mai il contenuto:
- ❌ `.section--scopri-i-servizi`
- ✅ `.section--cards-grid`

### Immagini
- Sempre `width` e `height` espliciti
- `loading="lazy"` per below the fold
- Decorative: `alt=""` + `aria-hidden="true"`

### CSS Custom Properties
Usa `var(--nome)` per colori nei componenti (permette override per sezione):
```scss
.section__title { color: var(--color-title); }
.section--dark { --color-title: #{$color-white}; }
```

### JavaScript
- Solo quando serve interattività reale
- GSAP per animazioni complesse
- Swiper per slider
- Guard clause: `if (!element) return;`
- Flag `isAnimating` per prevenire click multipli
