---
name: figma-to-code
description: |
  Usa questa skill AUTOMATICAMENTE quando l'utente:
  - Fornisce un link Figma (figma.com/design/*, figma.com/file/*)
  - Chiede di convertire un design/mockup in codice HTML/SCSS/JS
  - Menziona "dal design", "dal mockup", "implementa il design"
tools:
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - mcp__figma__get_design_context
  - mcp__figma__get_screenshot
  - mcp__figma__get_variable_defs
---

# Figma to Code

Converti design Figma in codice HTML, SCSS e JS production-ready.

---

## STEP 1: Setup iniziale

### 1.1 Carica linee guida
Leggi le linee guida dalla skill `ui-code` (inclusa in questo plugin) e seguile per tutto il codice generato.

### 1.2 Verifica struttura progetto
```
Glob: scss/**/*.scss
Glob: js/*.js
```

**Se la struttura NON esiste:**
> "Non trovo la struttura frontend nel progetto (scss/, js/, etc.). Vuoi che la crei?"

- Se l'utente conferma → esegui `/init-frontend`
- Se l'utente rifiuta → fermati e chiedi come procedere

**Se la struttura esiste:**
Analizzala e adattati ad essa. NON inventare cartelle diverse.

---

## STEP 2: Analisi del design Figma

### 2.1 Estrai contesto design
Usa `get_design_context` con il link fornito per ottenere:
- Struttura dei componenti
- Gerarchia dei layer
- Testi e contenuti

### 2.2 Screenshot di riferimento
Usa `get_screenshot` per avere un riferimento visivo del design.

### 2.3 Design tokens
Usa `get_variable_defs` per estrarre:
- Colori
- Spacing
- Typography

Mappa questi valori alle variabili SCSS esistenti nel progetto:
- **Valori simili**: usa le variabili esistenti (non generare nuovi valori)
- **Valori molto diversi**: chiedi conferma all'utente prima di modificare
- **Priorità**: il CSS esistente ha la precedenza

---

## STEP 3: Presenta struttura semantica

Dopo l'analisi, presenta la struttura usando i **tag HTML semantici appropriati**.

### 3.1 Mappatura semantica

Identifica il significato di ogni sezione e mappa al tag corretto:

| Contenuto nel design | Tag HTML |
|----------------------|----------|
| Testata con logo/nav | `<header>` |
| Menu di navigazione | `<nav>` |
| Contenuto principale | `<main>` |
| Sezione tematica | `<section>` |
| Contenuto autonomo (card, post, prodotto) | `<article>` |
| Sidebar, contenuto correlato | `<aside>` |
| Piè di pagina | `<footer>` |
| Titolo principale pagina | `<h1>` (uno solo!) |
| Titoli di sezione | `<h2>` |
| Sottosezioni | `<h3>`, `<h4>` |
| Immagine con didascalia | `<figure>` + `<figcaption>` |
| Lista di elementi simili | `<ul>` o `<ol>` con `<li>` |
| Azione (submit, toggle, etc.) | `<button>` |
| Navigazione (vai a pagina) | `<a href>` |

### 3.2 Gerarchia heading

Rispetta sempre la gerarchia dei titoli:

```
<h1> → Titolo pagina (UNO SOLO)
  <h2> → Sezioni principali
    <h3> → Sottosezioni
      <h4> → Dettagli
```

**MAI saltare livelli**: `<h1>` → `<h3>` è sbagliato.

### 3.3 Presenta la struttura

Mostra all'utente la struttura con i tag semantici:

```
Ho analizzato il design. Ecco la struttura semantica:

<header>
  ├── Logo (link a home)
  ├── <nav> Navigazione principale
  └── <a> CTA button (link)

<main>
  ├── <section> Hero
  │   ├── <h1> Titolo principale
  │   ├── <p> Sottotitolo
  │   └── <figure> Immagine hero
  │
  ├── <section> Servizi
  │   ├── <h2> Titolo sezione
  │   └── <ul> Lista di <article> card
  │
  └── <section> Contatti
      ├── <h2> Titolo sezione
      └── <form> Form contatto

<footer>
  ├── <nav> Link footer
  └── <p> Copyright

Questa struttura ti sembra corretta?
```

**Attendi conferma** prima di procedere.

### 3.4 Casi ambigui

Se non sei sicuro del tag semantico:

**CHIEDI ALL'UTENTE** spiegando:
```
Ho un dubbio su questo elemento:

Nel design c'è una griglia di "card" prodotto.
Potrebbero essere:
- A) <article> se sono contenuti autonomi (cliccabili, con info complete)
- B) <li> dentro <ul> se sono una lista di elementi simili
- C) Semplici <div> se sono solo layout

Come li consideri?
```

---

## STEP 4: Analisi e traduzione layout

Prima di generare il codice, analizza come tradurre i layout Figma in CSS.

> **Riferimento**: Per mappature dettagliate consulta `LAYOUT-TRANSLATION.md` in questa cartella

### 4.1 Identifica il tipo di layout

Per ogni sezione/componente, determina il pattern:

| Pattern Figma | Layout CSS |
|---------------|------------|
| Auto Layout horizontal | `display: flex` |
| Auto Layout vertical | `flex-direction: column` |
| Elementi in griglia regolare | `display: grid` con `auto-fit` |
| Elementi sovrapposti (overlay) | `position: relative` + `absolute` |
| Posizionamento libero | ⚠️ Richiede interpretazione (vedi 4.4) |

### 4.2 Traduci le proprietà Auto Layout

Se la sezione ha Auto Layout in Figma, mappa così:

| Proprietà Figma | CSS |
|-----------------|-----|
| `layoutMode: HORIZONTAL` | `flex-direction: row` |
| `layoutMode: VERTICAL` | `flex-direction: column` |
| `itemSpacing` | `gap` (normalizza a variabile spacing) |
| `paddingTop/Right/Bottom/Left` | `padding` |
| `primaryAxisAlignItems: MIN` | `justify-content: flex-start` |
| `primaryAxisAlignItems: CENTER` | `justify-content: center` |
| `primaryAxisAlignItems: MAX` | `justify-content: flex-end` |
| `primaryAxisAlignItems: SPACE_BETWEEN` | `justify-content: space-between` |
| `counterAxisAlignItems: MIN` | `align-items: flex-start` |
| `counterAxisAlignItems: CENTER` | `align-items: center` |
| `counterAxisAlignItems: MAX` | `align-items: flex-end` |

**Sizing dei figli:**

| Figma Sizing | CSS |
|--------------|-----|
| `layoutGrow: 1` | `flex: 1` |
| Sizing `FILL` | `flex: 1` o `width: 100%` |
| Sizing `HUG` | `width: fit-content` (o ometti) |
| Sizing `FIXED` | `width: [valore]px` |

### 4.3 Normalizza spacing alle variabili esistenti

**IMPORTANTE**: Non usare valori pixel arbitrari da Figma. Normalizza alle variabili del progetto.

**Prima**: Cerca le variabili spacing esistenti nel progetto:
```
Grep: spacing nel progetto scss/
Grep: \$gap nel progetto scss/
Grep: --spacing nel progetto scss/
```

**Poi**: Per ogni valore di spacing da Figma, trova la variabile più vicina:

| Valore Figma | Variabile progetto | Delta | Azione |
|--------------|-------------------|-------|--------|
| 22px | `$spacing-md` (24px) | 2px | ✅ Usa variabile |
| 47px | `$spacing-xl` (48px) | 1px | ✅ Usa variabile |
| 38px | `$spacing-lg` (32px) | 6px | ✅ Usa variabile |
| 55px | `$spacing-xl` (48px) | 7px | ⚠️ Chiedi conferma |
| 100px | `$spacing-2xl` (64px) | 36px | ❓ Chiedi conferma |

**Regola del delta**:
- Delta ≤ 8px → usa la variabile più vicina senza chiedere
- Delta > 8px → chiedi conferma all'utente

**Se il delta è grande**, chiedi:
```
Ho trovato uno spacing di 100px nel design.
La variabile più vicina è $spacing-2xl (64px) con un delta di 36px.

Come procedo?
- A) Uso $spacing-2xl (64px)
- B) Uso $spacing-3xl (96px) se esiste
- C) Questo spacing è intenzionale, mantieni 100px
```

**Applica a**: `gap`, `padding`, `margin`, `row-gap`, `column-gap`

### 4.4 Presenta la strategia di layout

Prima di generare, mostra all'utente la strategia:

```
Layout identificati:

1. **Header**
   → Flexbox row, space-between, items center

2. **Hero**
   → Flexbox row (desktop), gap var(--spacing-xl)
   → Mobile: stack verticale

3. **Cards grid**
   → CSS Grid, auto-fit, min 300px
   → Mobile: 1 colonna

4. **Footer**
   → Grid 4 colonne
   → Mobile: stack verticale

Questa strategia ti sembra corretta?
```

**Attendi conferma** prima di procedere.

### 4.5 Gestione casi ambigui

Quando il layout Figma non ha Auto Layout o è difficile da interpretare:

**CHIEDI ALL'UTENTE** spiegando:
1. Cosa hai trovato nel design (es. "elementi posizionati liberamente senza Auto Layout")
2. Perché è ambiguo (es. "non è chiaro se dovrebbero essere una griglia o elementi indipendenti")
3. Le opzioni possibili (es. "Posso interpretarlo come flexbox row oppure come grid 3 colonne")

Esempio:
```
Ho un dubbio sul layout di questa sezione:

Nel design vedo 3 card posizionate in riga ma senza Auto Layout.
Non è chiaro se:
- A) Dovrebbero essere una griglia responsive (CSS Grid)
- B) Dovrebbero rimanere sempre in riga (Flexbox)
- C) Hanno posizioni specifiche per un motivo

Come preferisci che le gestisca?
```

### 4.6 Regole per position absolute

Usa `position: absolute` **SOLO** per:
- ✅ Overlay e modal
- ✅ Badge e notifiche su icone
- ✅ Elementi decorativi di sfondo
- ✅ Tooltip

**MAI** per:
- ❌ Layout strutturale di sezioni
- ❌ Posizionamento di colonne
- ❌ Allineamento elementi in riga/griglia

---

## STEP 5: Strategia responsive

Definisci come il layout si adatterà ai diversi viewport.

### 5.1 Usa breakpoint e typography esistenti

**IMPORTANTE**: Prima di definire media query o font-size:

```
Grep: @media nel progetto scss/
Grep: breakpoint nel progetto scss/
Grep: font-size nel progetto scss/
```

Se il progetto ha già:
- **Breakpoint definiti** → usa quelli (es. `$breakpoint-md`, `@include media-md`)
- **Scale tipografiche** → usa quelle (es. `$font-size-lg`, `--text-xl`)
- **Mixin responsive** → usa quelli (es. `@include respond-to(tablet)`)

**MAI creare nuovi breakpoint o scale se esistono già nel progetto.**

### 5.2 Chiedi versione mobile

Se il design Figma mostra solo desktop:

```
Vedo solo la versione desktop nel design (1440px).

Hai una versione mobile/tablet da cui prendere riferimento?
- Se sì, fornisci il link al frame mobile
- Se no, applico pattern responsive standard

[Attendi risposta]
```

### 5.3 Pattern responsive automatici

Se non c'è versione mobile, applica questi pattern standard:

| Layout desktop | Comportamento mobile |
|----------------|----------------------|
| 2 colonne affiancate | Stack verticale |
| Grid 3-4 colonne | 2 col tablet → 1 col mobile |
| Nav orizzontale | Hamburger (se componente esiste) |
| Hero con immagine laterale | Immagine sopra/sotto il testo |
| Font-size grandi | Scala proporzionale (usa variabili!) |
| Spacing XL | Riduzione a MD/LG |
| Padding laterali ampi | Riduzione ~50% |

### 5.4 Presenta strategia responsive

Mostra all'utente come si comporterà ogni sezione:

```
Strategia responsive (usando i breakpoint del progetto):

1. **Header**
   - Desktop: nav inline
   - Mobile ($breakpoint-md): [hamburger se esiste / nav stack]

2. **Hero**
   - Desktop: 2 colonne, gap var(--spacing-xl)
   - Tablet: gap ridotto var(--spacing-lg)
   - Mobile: stack verticale, immagine sotto

3. **Cards grid**
   - Desktop: 3 colonne (grid auto-fit min 320px)
   - Mobile: 1 colonna

4. **Footer**
   - Desktop: 4 colonne
   - Mobile: stack verticale

Variabili usate dal progetto:
- Breakpoint: $breakpoint-md (768px), $breakpoint-lg (1024px)
- Spacing: var(--spacing-md), var(--spacing-lg), var(--spacing-xl)

Procedo con questa strategia?
```

**Attendi conferma** prima di procedere.

### 5.5 Casi ambigui

Se un pattern non è ovvio, chiedi:

```
Ho un dubbio sul comportamento responsive di questa sezione:

La griglia di partner/loghi è 6 elementi in riga su desktop.
Non è chiaro come gestirla su mobile:
- A) 3 colonne su tablet, 2 su mobile
- B) Slider orizzontale (swiper)
- C) Stack verticale (6 righe)
- D) Nascondi su mobile

Come preferisci?
```

---

## STEP 6: Semplificazione struttura (Flatten)

Prima di generare il codice, semplifica la struttura eliminando wrapper inutili.

### 5.1 Identifica wrapper superflui

Per ogni frame Figma, valuta se serve realmente un elemento HTML:

| Condizione | Azione |
|------------|--------|
| Frame con 1 solo figlio, nessuno styling | Elimina, promuovi il figlio |
| Frame solo per padding | Elimina, sposta padding al parent o figlio |
| Frame solo per raggruppamento layer | Elimina, non è strutturale |
| Frame con styling (bg, border, shadow) | Mantieni |
| Frame con più figli (layout) | Mantieni |
| Frame con significato semantico | Mantieni, usa tag appropriato |

### 5.2 Regole di semplificazione

**Regola 1: Singolo figlio senza styling**
```
Figma: Frame > Frame > Text
HTML:  <p>Text</p>  ✓
       <div><div><p>Text</p></div></div>  ✗
```

**Regola 2: Padding wrapper**
```
Figma: Frame (padding 24) > Content
HTML:  .content { padding: var(--spacing-md); }
       Non: <div class="wrapper"><div class="content">
```

**Regola 3: Max nesting**
```
Ideale:  section > container > element
Limite:  section > container > row > element > sub-element (max 5)
```

### 5.3 Quando il wrapper serve

Mantieni un elemento HTML se ha almeno UNO di questi:
- **Styling visivo**: background, border, shadow, border-radius
- **Layout**: è un flex/grid container con più figli
- **Interattività**: target per JS o link
- **Semantica**: raggruppa contenuto con significato (`<article>`, `<figure>`, etc.)

### 5.4 Presenta struttura semplificata

Mostra all'utente il risultato del flatten:

```
Struttura semplificata:

Figma aveva 14 frame annidati → HTML avrà 5 livelli

Elementi rimossi:
- "Frame 427" → solo padding, spostato su .hero
- "Content wrapper" → 1 figlio, nessuno styling
- "Text group" → raggruppamento layer, non strutturale

Struttura finale:
section.hero
  └── div.hero__inner (flex container)
      ├── div.hero__content
      │   ├── h1.hero__title
      │   └── p.hero__text
      └── figure.hero__image

Procedo con questa struttura?
```

**Attendi conferma** prima di procedere.

### 5.5 Casi ambigui

Se non sei sicuro che un wrapper serva:

**CHIEDI ALL'UTENTE** spiegando:
```
Ho un dubbio su questo elemento:

Nel design c'è un frame "Card container" che contiene solo la card.
Non ha styling visibile, ma potrebbe servire per:
- A) Spacing/allineamento futuro
- B) Era solo organizzativo in Figma

Lo elimino o lo mantengo?
```

---

## STEP 7: Generazione codice

Ora genera il codice seguendo la strategia di layout e la struttura semplificata.

### Modalità default: con conferme
Per ogni sezione:

1. **Annuncia** cosa stai per generare
2. **Genera** HTML + SCSS + JS (se necessario)
3. **Mostra** il codice generato
4. **Chiedi**: "Questa sezione va bene? Modifiche o procedo con la prossima?"

### Modalità veloce: senza conferme
Se l'utente dice:
- "procedi tutto"
- "senza conferme"
- "vai avanti"
- "genera tutto"

→ Genera tutte le sezioni senza fermarti, poi mostra il riepilogo finale.

---

## STEP 8: Gestione immagini

### Default: Placeholder
Usa sempre placeholder per le immagini:
```html
<img src="https://placehold.co/[WIDTH]x[HEIGHT]"
     alt="[descrizione]"
     width="[WIDTH]"
     height="[HEIGHT]"
     loading="lazy">
```

Estrai le dimensioni dal design Figma.

### Su richiesta: Download da Figma
Solo se l'utente chiede esplicitamente:
- "scarica le immagini"
- "usa le immagini del design"
- "download assets"

→ Scarica gli asset da Figma e salvali in `images/`

---

## STEP 9: Riepilogo finale

Al termine, mostra:

```
✓ Conversione completata

File creati/modificati:
- index.html (o nome file)
- scss/blocks/_header.scss
- scss/blocks/_hero.scss
- scss/blocks/_[sezione].scss
- js/main.js (se modificato)

Note:
- Immagini: usati placeholder, sostituire con immagini reali
- [altre note rilevanti]

Vuoi che riveda qualche sezione?
```

---

## Regole importanti

### MAI fare:
- ❌ Inventare strutture cartelle diverse da quelle esistenti
- ❌ Generare tutto senza chiedere conferma (a meno che richiesto)
- ❌ Scaricare immagini senza richiesta esplicita
- ❌ Ignorare le linee guida di ui-code

### SEMPRE fare:
- ✅ Verificare la struttura esistente prima di scrivere
- ✅ Chiedere conferma sulla struttura identificata
- ✅ Procedere sezione per sezione
- ✅ Seguire le convenzioni delle linee guida ui-code
- ✅ Usare le variabili SCSS esistenti nel progetto
