# HTML Guidelines

Pattern e convenzioni per markup HTML semantico e accessibile.

---

## Struttura documento

Usa il `template.html` esistente nel progetto come base. Se non esiste, chiedi di eseguire `/init-frontend`.

### Head
```html
<!doctype html>
<html lang="it">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="">
    <title></title>

    <!-- Fonts (preconnect) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <!-- External CSS (libraries) PRIMA di main.css -->
    <!-- <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@VERSION/swiper-bundle.min.css"> -->

    <!-- Main CSS -->
    <link href="/css/main.css" rel="stylesheet">
</head>
```

### Body structure
```html
<body class="page--home">
    <a href="#main-content" class="skip-link">Salta al contenuto</a>

    <header class="header">...</header>

    <main class="content" id="main-content">...</main>

    <footer class="footer">...</footer>

    <!-- External JS (libraries) -->
    <!-- <script src="https://cdn.jsdelivr.net/npm/gsap@VERSION/dist/gsap.min.js"></script> -->

    <!-- Custom JS sempre ultimo -->
    <script src="/js/main.js"></script>
</body>
```

**Regole:**
- Skip link come primo elemento (accessibilità)
- Class sul body per tipo pagina: `page--home`, `page--contact`, etc.
- Main con `class="content"` e `id="main-content"`
- Scripts in fondo al body (non bloccano rendering)
- Ordine scripts: librerie esterne → custom JS

---

## Section Pattern

Pattern standard per le sezioni di contenuto:

```html
<section class="section section--layout-name" id="anchor_nome">
    <div class="section__inner">

        <!-- Optional: contenuto prima del blocco principale -->
        <div class="section__block section__block--before">...</div>

        <!-- Sempre presente -->
        <div class="section__block section__block--main">
            <div class="section__header">
                <p class="intro">...</p>
                <h1>...</h1>
            </div>
            <div class="section__text">...</div>
            <div class="section__media">...</div>
        </div>

        <!-- Optional: contenuto dopo il blocco principale -->
        <div class="section__block section__block--after">...</div>

    </div>
</section>
```

**Regole:**
- `section__block--main` sempre presente
- `section__block--before/after` opzionali
- Modifier di layout sulla section: `section--hero-media`, `section--cards-grid`
- ID con prefisso `anchor_` per ancore

---

## Immagini

### Content image (significativa)
```html
<img src="https://placehold.co/600x400"
     alt="Descrizione significativa del contenuto"
     width="600"
     height="400"
     loading="lazy">
```

### Decorative image
```html
<img src="https://placehold.co/24x24"
     alt=""
     width="24"
     height="24"
     aria-hidden="true"
     role="presentation">
```

**Regole:**
- Sempre `width` e `height` espliciti (previene layout shift)
- `loading="lazy"` per immagini below the fold (NON per hero/above the fold)
- `alt` descrittivo per immagini significative
- Decorative: `alt=""` + `aria-hidden="true"` + `role="presentation"`
- Placeholder: `https://placehold.co/[WIDTH]x[HEIGHT]`

---

## SVG Inline (icone)

```html
<svg aria-hidden="true"
     focusable="false"
     width="24"
     height="24"
     viewBox="0 0 24 24">
    <path fill="currentColor" d="..."></path>
</svg>
```

**Regole:**
- `aria-hidden="true"` - nasconde da screen reader
- `focusable="false"` - previene focus in IE/Edge legacy
- `fill="currentColor"` - eredita colore da CSS
- Sempre `width` e `height` espliciti

---

## Buttons

### Button con testo
```html
<button class="btn btn--solid">Iscriviti</button>
```

### Icon-only button
```html
<button class="btn btn--icon" aria-label="Apri menu">
    <svg aria-hidden="true" focusable="false">...</svg>
</button>
```

### Toggle button (menu, accordion)
```html
<button id="menu-toggle"
        aria-label="Menu"
        aria-expanded="false"
        aria-controls="nav-overlay">
    Menu
</button>
```

**Regole:**
- `aria-label` obbligatorio per icon-only buttons
- `aria-expanded` per toggle (menu, accordion, dropdown)
- `aria-controls` collega al pannello controllato (tramite ID)

---

## Forms

```html
<form action="/newsletter/" method="post">
    <label for="newsletter-email" class="visually-hidden">Email</label>
    <input type="email"
           id="newsletter-email"
           name="email"
           placeholder="La tua email">
    <button type="submit" class="btn btn--solid">Iscriviti</button>
</form>
```

**Regole:**
- Label sempre presente con `for` collegato a `id`
- `.visually-hidden` per label nascoste visivamente (ma accessibili a screen reader)
- `type` appropriato su input (`email`, `text`, `tel`, etc.)
- `type="submit"` esplicito sul button

---

## Link

### Link standard
```html
<a href="/pagina/">Testo link</a>
```

### Link esterno
```html
<a href="https://example.com" target="_blank" rel="noopener noreferrer">
    Sito esterno
    <span class="visually-hidden">(apre in nuova finestra)</span>
</a>
```

### Link con icona
```html
<a href="/pagina/" class="link link--icon">
    <span>Testo link</span>
    <svg aria-hidden="true" focusable="false">...</svg>
</a>
```

---

## Liste

### Navigation list
```html
<nav aria-label="Menu principale">
    <ul role="list">
        <li><a href="/">Home</a></li>
        <li><a href="/chi-siamo/">Chi siamo</a></li>
        <li><a href="/contatti/">Contatti</a></li>
    </ul>
</nav>
```

### Content list
```html
<ul role="list" class="feature-list">
    <li class="feature-list__item">...</li>
    <li class="feature-list__item">...</li>
</ul>
```

**Nota:** `role="list"` necessario quando si rimuove `list-style` con CSS (Safari VoiceOver fix).
