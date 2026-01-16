# JavaScript Guidelines

Pattern e convenzioni per JavaScript vanilla con GSAP e Swiper.

---

## Quando usare JavaScript

Includi JS solo quando serve vera interattività:
- Toggle states (menu, accordion, modal)
- Scroll-based animations (GSAP + ScrollTrigger)
- Carousel/slider (Swiper)
- Animazioni complesse (GSAP)

**NON usare JS per:**
- Hover effects → CSS
- Semplici transizioni → CSS
- Layout → CSS

---

## Struttura main.js

Il boilerplate è già in `js/main.js` dopo `/init-frontend`.

```javascript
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

// Init
document.addEventListener("DOMContentLoaded", () => {
    // gsap.registerPlugin(ScrollTrigger);
    // componentName();
});
```

### Variabili globali disponibili
- `view` - viewport corrente: `'small'`, `'medium'`, `'large'`, `'xlarge'`
- `prefersReducedMotion` - `true` se utente preferisce animazioni ridotte

---

## Component Function Pattern

```javascript
function componentName() {
    const elements = document.querySelectorAll('.selector');
    if (!elements.length) return;  // Guard clause

    elements.forEach(element => {
        let isAnimating = false;
        let isOpen = false;

        element.addEventListener('click', (e) => {
            e.preventDefault();
            if (isAnimating) return;  // Prevent multiple clicks

            isAnimating = true;
            // ... animation logic
        });
    });
}
```

**Pattern chiave:**
- Guard clause all'inizio: `if (!elements.length) return;`
- Flag `isAnimating` per prevenire click multipli
- `forEach` per gestire multiple istanze

---

## GSAP Patterns

### Initial state
```javascript
gsap.set(element, { height: 0, autoAlpha: 0 });
```

### Single animation
```javascript
gsap.to(element, {
    duration: 0.5,
    autoAlpha: 1,
    ease: "power2.out"
});
```

### Timeline (sequences)
```javascript
const tl = gsap.timeline({
    onComplete: () => { isAnimating = false; }
});

tl.to(element1, { duration: 0.3, autoAlpha: 1 })
  .to(element2, { duration: 0.3, y: 0 }, "-=0.1");  // overlap
```

### Performance con will-change
```javascript
gsap.set(element, { willChange: "opacity, transform" });

gsap.to(element, {
    duration: 0.5,
    autoAlpha: 1,
    onComplete: () => {
        gsap.set(element, { willChange: "auto" });  // Cleanup!
    }
});
```

### Reduced Motion
```javascript
if (!prefersReducedMotion) {
    gsap.to(element, { duration: 0.5, y: 0, autoAlpha: 1 });
} else {
    gsap.set(element, { y: 0, autoAlpha: 1 });  // Instant, no animation
}
```

---

## ScrollTrigger

### Trigger on scroll
```javascript
ScrollTrigger.create({
    trigger: element,
    start: "top 80%",
    once: true,
    onEnter: () => {
        gsap.to(element, { autoAlpha: 1, y: 0 });
    }
});
```

### Body class on scroll (es. header sticky)
```javascript
ScrollTrigger.create({
    start: "150px top",
    onEnter: () => document.body.classList.add('scrolled'),
    onLeaveBack: () => document.body.classList.remove('scrolled'),
});
```

### Staggered reveal
```javascript
const items = document.querySelectorAll('.card');

gsap.set(items, { autoAlpha: 0, y: 30 });

ScrollTrigger.create({
    trigger: '.cards-container',
    start: "top 80%",
    once: true,
    onEnter: () => {
        gsap.to(items, {
            autoAlpha: 1,
            y: 0,
            duration: 0.5,
            stagger: 0.1,
            ease: "power2.out"
        });
    }
});
```

---

## Swiper

### Init pattern
```javascript
function sliderName() {
    const sliders = document.querySelectorAll('.swiper.slider-class');
    if (!sliders.length) return;

    sliders.forEach(slider => {
        new Swiper(slider, {
            slidesPerView: 1.2,
            spaceBetween: 20,
            navigation: {
                nextEl: slider.querySelector('.swiper-button-next'),
                prevEl: slider.querySelector('.swiper-button-prev'),
            },
            pagination: {
                el: slider.querySelector('.swiper-pagination'),
                clickable: true,
            },
            breakpoints: {
                768: { slidesPerView: 2, spaceBetween: 30 },
                1024: { slidesPerView: 3, spaceBetween: 30 }
            }
        });
    });
}
```

### HTML per Swiper
```html
<div class="swiper slider-class">
    <div class="swiper-wrapper">
        <div class="swiper-slide">...</div>
        <div class="swiper-slide">...</div>
    </div>
    <div class="swiper-pagination"></div>
    <button class="swiper-button-prev"></button>
    <button class="swiper-button-next"></button>
</div>
```

---

## Accessibility in JS

### Toggle con aria-expanded
```javascript
const button = document.querySelector('#menu-toggle');
const panel = document.querySelector('#nav-overlay');
let isOpen = false;

button.addEventListener('click', () => {
    isOpen = !isOpen;
    button.setAttribute('aria-expanded', isOpen.toString());
    // ... toggle animation
});
```

### Generate unique ID per aria-controls
```javascript
const contentId = 'panel-' + Math.random().toString(36).substring(2, 11);
content.setAttribute('id', contentId);
button.setAttribute('aria-controls', contentId);
```

---

## Conventions

| Cosa | Convenzione |
|------|-------------|
| Opacity | `autoAlpha` invece di `opacity` (gestisce anche visibility) |
| Performance | `willChange` prima, `willChange: "auto"` dopo |
| Click multipli | Flag `isAnimating` |
| Guard clause | `if (!element) return;` all'inizio |
| Easing open | `power2.out` |
| Easing close | `power2.in` |
| Durata UI | 0.3-0.5s |
| Durata scroll effects | 0.8-1.5s |

---

## External Libraries

Includi via CDN (jsdelivr) nel template HTML:

```html
<!-- Swiper -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css">
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

<!-- GSAP + ScrollTrigger -->
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/gsap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/ScrollTrigger.min.js"></script>
```

Registra plugin in DOMContentLoaded:
```javascript
document.addEventListener("DOMContentLoaded", () => {
    gsap.registerPlugin(ScrollTrigger);
});
```
