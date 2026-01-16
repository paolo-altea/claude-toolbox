# Plugin Template

Usa questo template per creare nuovi plugin.

## Come usare

1. Copia questa cartella con un nuovo nome:
   ```bash
   cp -r plugins/_template plugins/mio-plugin
   ```

2. Modifica `plugin.json` con nome e descrizione

3. Aggiungi/modifica i componenti:
   - `commands/` - Slash commands (`/mio-comando`)
   - `skills/` - Skills contestuali
   - `agents/` - Agenti specializzati
   - `hooks/` - Event handlers

4. Registra il plugin in `marketplace.json`

5. Testa localmente:
   ```bash
   claude --plugin-dir ./plugins/mio-plugin
   ```

## Struttura

```
mio-plugin/
├── .claude-plugin/
│   └── plugin.json       # Manifest (obbligatorio)
├── commands/             # Slash commands
│   └── comando.md
├── skills/               # Skills
│   └── skill-name/
│       └── SKILL.md
├── agents/               # Agents
│   └── agent.md
├── hooks/                # Hooks
│   └── hooks.json
└── README.md             # Documentazione
```

## Note

- Non tutti i componenti sono obbligatori
- Rimuovi le cartelle che non usi
- Aggiorna `plugin.json` per riflettere i componenti presenti
