# Figma to Code Plugin

Converti design Figma in codice HTML, SCSS e JavaScript production-ready.

## Componenti inclusi

### Skills

| Skill | Descrizione |
|-------|-------------|
| `figma-to-code` | Workflow principale per conversione Figma → codice |
| `ui-code` | Linee guida per HTML semantico, SCSS BEM, JS vanilla |

### Agents

| Agent | Descrizione |
|-------|-------------|
| `figma-to-code` | Modalità background (autonoma, senza conferme) |

### Commands

| Command | Descrizione |
|---------|-------------|
| `/init-frontend` | Crea struttura cartelle per progetto frontend |

## Uso

### Conversione interattiva (default)

Fornisci un link Figma e la skill si attiva automaticamente:

```
Converti questo design: https://figma.com/design/xxx/...
```

La skill ti guiderà step-by-step:
1. Analisi del design
2. Presentazione struttura semantica
3. Strategia layout e responsive
4. Generazione codice con conferme

### Conversione in background

Per esecuzione autonoma senza interazione:

```
Converti questo design in background: https://figma.com/design/xxx/...
```

## Requisiti

- MCP Server Figma configurato (`mcp__figma__*`)
- Permessi per Read, Write, Edit, Glob, Grep

## File di riferimento

Il plugin include documentazione dettagliata:

```
skills/
├── figma-to-code/
│   ├── SKILL.md              # Workflow principale
│   └── LAYOUT-TRANSLATION.md # Mappatura Figma → CSS
└── ui-code/
    ├── SKILL.md              # Linee guida generali
    ├── HTML.md               # Pattern HTML semantico
    ├── SCSS.md               # Convenzioni BEM/SCSS
    ├── JS.md                 # Pattern JavaScript
    └── REFERENCE.md          # Quick reference variabili
```
