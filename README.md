# Claude Toolbox

Plugin e strumenti condivisi per Claude Code.

## Installazione

### 1. Aggiungi il marketplace

```bash
/plugin marketplace add YOUR-ORG/claude-toolbox
```

### 2. Installa i plugin

```bash
# Vedi plugin disponibili
/plugin marketplace list claude-toolbox

# Installa un plugin
/plugin install PLUGIN-NAME@claude-toolbox
```

## Struttura

```
claude-toolbox/
├── .claude-plugin/
│   └── marketplace.json      # Manifest principale
├── plugins/
│   └── nome-plugin/          # Ogni plugin in una cartella
│       ├── .claude-plugin/
│       │   └── plugin.json   # Manifest del plugin
│       ├── commands/         # Slash commands
│       ├── skills/           # Skills contestuali
│       ├── agents/           # Agenti specializzati
│       └── hooks/            # Event handlers
└── README.md
```

## Creare un nuovo plugin

1. Crea cartella in `plugins/nome-plugin/`
2. Aggiungi `.claude-plugin/plugin.json`
3. Aggiungi i componenti (commands, skills, etc.)
4. Registra in `marketplace.json`

Vedi `plugins/_template/` per un esempio.

## Plugin disponibili

| Plugin | Descrizione |
|--------|-------------|
| figma-to-code | Converti design Figma in codice HTML/SCSS/JS |
| _template | Template per nuovi plugin |

## Contribuire

1. Crea branch per il tuo plugin
2. Segui la struttura in `_template`
3. Testa con `claude --plugin-dir ./plugins/tuo-plugin`
4. Apri PR
