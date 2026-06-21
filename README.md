# Claude Toolbox

Plugin e strumenti condivisi per Claude Code.

## Installazione

### 1. Aggiungi il marketplace

```bash
/plugin marketplace add paolo-altea/claude-toolbox
```

### 2. Installa i plugin

```bash
# Vedi plugin disponibili
/plugin marketplace list claude-toolbox

# Installa un plugin
/plugin install figma-to-code@claude-toolbox
```

## Plugin disponibili

| Plugin | Descrizione |
|--------|-------------|
| [figma-to-code](./plugins/figma-to-code/) | Converti design Figma in codice HTML/SCSS/JS production-ready |
| [hermes-tweet](./plugins/hermes-tweet/) | Workflow read-first per ricerca e automazione X/Twitter con azioni approvate |
| [toolbox-updater](./plugins/toolbox-updater/) | Notifica automatica quando ci sono aggiornamenti per i plugin |

## Creare un nuovo plugin

Usa `plugins/_template/` come base per creare nuovi plugin:

```bash
# 1. Copia il template
cp -r plugins/_template plugins/mio-plugin

# 2. Modifica plugin.json con nome e descrizione

# 3. Aggiungi i tuoi componenti (commands, skills, agents, hooks)

# 4. Registra il plugin in .claude-plugin/marketplace.json

# 5. Testa localmente
claude --plugin-dir ./plugins/mio-plugin
```

## Struttura

```
claude-toolbox/
├── .claude-plugin/
│   └── marketplace.json      # Manifest principale
├── plugins/
│   ├── _template/            # Template per nuovi plugin
│   ├── figma-to-code/        # Conversione Figma → codice
│   │   ├── .claude-plugin/
│   │   ├── commands/
│   │   ├── skills/
│   │   └── agents/
│   └── toolbox-updater/      # Notifiche aggiornamenti
│       ├── .claude-plugin/
│       └── hooks/
└── README.md
```

## Contribuire

1. Crea branch per il tuo plugin
2. Copia `_template` e personalizza
3. Testa con `claude --plugin-dir ./plugins/tuo-plugin`
4. Apri PR
