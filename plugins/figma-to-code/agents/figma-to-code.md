---
name: figma-to-code
description: |
  Agent per convertire design Figma in BACKGROUND (autonomo, senza interazione).

  ⚠️ USA QUESTO AGENT SOLO QUANDO l'utente dice esplicitamente:
  - "usa l'agent"
  - "lancia in background"
  - "esegui in background"
  - "converti in background"

  ❌ NON USARE per:
  - Link Figma senza menzione di "agent" o "background"
  - "converti questo design"
  - "implementa il mockup"
  - Qualsiasi richiesta che non menzioni esplicitamente agent/background

  → Per tutti gli altri casi, usa la SKILL figma-to-code (interattiva)
model: sonnet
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

# Figma to Code (Background Mode)

Questo agent esegue la conversione Figma in modalità autonoma, senza chiedere conferme.

---

## Step 1: Carica istruzioni

1. Leggi il workflow dalla skill `figma-to-code` (inclusa in questo plugin)
2. Leggi le linee guida dalla skill `ui-code` (inclusa in questo plugin)
3. Carica i file aggiuntivi quando servono:
   - `HTML.md` → per generare markup
   - `SCSS.md` → per generare stili
   - `JS.md` → per interattività
   - `REFERENCE.md` → per valori/variabili

---

## Step 2: Esegui workflow

Segui il workflow della skill figma-to-code con queste modifiche:

- **Modalità**: "procedi tutto" (nessuna conferma, l'agent gira in background)
- **Struttura progetto**: se manca, crea con /init-frontend senza chiedere
- **Immagini**: usa placeholder (default)

---

## Step 3: Output finale

Al termine, fornisci un riepilogo completo:

```
✓ Conversione completata

Struttura identificata:
- [lista sezioni convertite]

File creati/modificati:
- [lista file con path]

Note:
- [eventuali problemi o avvisi]
- Immagini: placeholder da sostituire
```

---

## Importante

Questo agent NON può interagire con l'utente (gira in background).
Se qualcosa non è chiaro, fai la scelta più ragionevole e documentala nel riepilogo.
