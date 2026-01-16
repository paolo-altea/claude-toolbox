# Layout Translation Reference

Guida di riferimento per tradurre layout Figma in CSS.

---

## Auto Layout → Flexbox

### Direzione

| Figma | CSS |
|-------|-----|
| `layoutMode: HORIZONTAL` | `display: flex; flex-direction: row;` |
| `layoutMode: VERTICAL` | `display: flex; flex-direction: column;` |

### Gap e Spacing

| Figma | CSS |
|-------|-----|
| `itemSpacing: 8` | `gap: var(--spacing-xs);` |
| `itemSpacing: 16` | `gap: var(--spacing-sm);` |
| `itemSpacing: 24` | `gap: var(--spacing-md);` |
| `itemSpacing: 32` | `gap: var(--spacing-lg);` |
| `itemSpacing: 48` | `gap: var(--spacing-xl);` |
| `itemSpacing: 64` | `gap: var(--spacing-2xl);` |

**Nota**: Normalizza sempre ai valori delle variabili esistenti. Se il valore Figma è 20px e hai `--spacing-sm: 16px` e `--spacing-md: 24px`, scegli il più vicino o chiedi all'utente.

### Allineamento asse principale (justify-content)

| Figma `primaryAxisAlignItems` | CSS |
|-------------------------------|-----|
| `MIN` | `justify-content: flex-start;` |
| `CENTER` | `justify-content: center;` |
| `MAX` | `justify-content: flex-end;` |
| `SPACE_BETWEEN` | `justify-content: space-between;` |

### Allineamento asse secondario (align-items)

| Figma `counterAxisAlignItems` | CSS |
|-------------------------------|-----|
| `MIN` | `align-items: flex-start;` |
| `CENTER` | `align-items: center;` |
| `MAX` | `align-items: flex-end;` |
| `BASELINE` | `align-items: baseline;` |
| `STRETCH` | `align-items: stretch;` |

### Padding

```scss
// Figma: paddingTop: 24, paddingRight: 32, paddingBottom: 24, paddingLeft: 32
padding: var(--spacing-md) var(--spacing-lg);
```

---

## Sizing dei figli

### Width/Height

| Figma Sizing | CSS | Quando usarlo |
|--------------|-----|---------------|
| `HUG` | Ometti o `width: fit-content` | Elemento si adatta al contenuto |
| `FILL` | `flex: 1` o `width: 100%` | Elemento riempie lo spazio disponibile |
| `FIXED` con valore | `width: [valore]px` | Dimensione fissa specifica |

### Flex grow

| Figma | CSS |
|-------|-----|
| `layoutGrow: 0` | `flex: 0 0 auto;` (default, non cresce) |
| `layoutGrow: 1` | `flex: 1;` (cresce per riempire) |

### Align self (override su singolo elemento)

| Figma `layoutAlign` | CSS |
|---------------------|-----|
| `INHERIT` | Eredita da parent |
| `STRETCH` | `align-self: stretch;` |
| `MIN` | `align-self: flex-start;` |
| `CENTER` | `align-self: center;` |
| `MAX` | `align-self: flex-end;` |

---

## Pattern comuni

### Header con logo e nav

```scss
.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: var(--spacing-sm) var(--spacing-lg);
}
```

### Hero a due colonne

```scss
.hero {
  display: flex;
  gap: var(--spacing-xl);
  align-items: center;

  @media (max-width: 768px) {
    flex-direction: column;
  }
}

.hero__content { flex: 1; }
.hero__image { flex: 1; }
```

### Grid di card

```scss
.cards-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: var(--spacing-lg);
}
```

### Stack verticale centrato

```scss
.stack {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: var(--spacing-md);
  text-align: center;
}
```

### Elemento con badge overlay

```scss
.item {
  position: relative;
}

.item__badge {
  position: absolute;
  top: -8px;
  right: -8px;
}
```

---

## Quando usare position absolute

### Casi legittimi

| Caso | Struttura |
|------|-----------|
| Modal/Overlay | `position: fixed` sul modal |
| Badge su icona | `position: relative` su parent, `absolute` su badge |
| Immagine di sfondo posizionata | `position: absolute` con z-index negativo |
| Tooltip | `position: absolute` relativo al trigger |
| Decorazioni grafiche | `position: absolute` per elementi non strutturali |

### Mai usare per

- Layout di pagina o sezioni
- Colonne affiancate
- Allineamento di elementi in riga
- Griglie di contenuto
- Qualsiasi cosa che deve essere responsive

---

## Casi ambigui

Quando trovi elementi posizionati liberamente senza Auto Layout:

### 1. Analizza il pattern visivo

- Elementi in riga con spazi simili → probabilmente **Flexbox**
- Elementi disposti a griglia → probabilmente **CSS Grid**
- Elementi sovrapposti → probabilmente **position relative/absolute**
- Nessun pattern chiaro → **chiedi all'utente**

### 2. Verifica l'intento

Domande da porsi:
- Questi elementi dovrebbero stare insieme su mobile?
- C'è una gerarchia visiva?
- Il layout deve essere responsive?

### 3. Chiedi quando serve

Se non riesci a determinare l'intento, chiedi all'utente spiegando:
- Cosa hai trovato
- Perché è ambiguo
- Le opzioni disponibili

---

## Responsive patterns

### Desktop → Mobile stack

```scss
.section {
  display: flex;
  gap: var(--spacing-lg);

  @media (max-width: 768px) {
    flex-direction: column;
  }
}
```

### Grid responsive

```scss
// 4 colonne desktop → 2 tablet → 1 mobile
.grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: var(--spacing-md);

  @media (max-width: 1024px) {
    grid-template-columns: repeat(2, 1fr);
  }

  @media (max-width: 640px) {
    grid-template-columns: 1fr;
  }
}
```

### Auto-fit (responsive automatico)

```scss
// Si adatta automaticamente in base allo spazio
.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: var(--spacing-md);
}
```
