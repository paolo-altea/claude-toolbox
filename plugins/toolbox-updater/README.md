# toolbox-updater

Notifica automatica quando ci sono aggiornamenti disponibili per i plugin del marketplace.

## Come funziona

Quando usi una skill o un agent del marketplace, questo plugin:

1. **Controlla** se ci sono aggiornamenti disponibili (confronto commit hash)
2. **Notifica** se trova aggiornamenti, mostrando come aggiornare
3. **Blocca** temporaneamente per darti tempo di decidere
4. **Prosegue** se ripeti il comando (hai scelto di non aggiornare ora)
5. **Non disturba più** per il resto della sessione

## Comportamento

```
Prima volta con aggiornamenti disponibili:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  AGGIORNAMENTO DISPONIBILE per claude-toolbox
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Versione locale:  abc1234
  Versione remota:  def5678

  Per aggiornare:
    /plugin marketplace update claude-toolbox

  Per continuare senza aggiornare:
    Ripeti il comando precedente
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Se ripeti il comando, prosegue senza chiedere più.

## Installazione

```bash
/plugin install toolbox-updater@claude-toolbox
```

## Note tecniche

- Usa `git ls-remote` per controllare il commit remoto (timeout 5 sec)
- Fallisce silenziosamente se offline o in caso di errori di rete
- I flag di sessione sono in `/tmp/claude-toolbox-updater/`
- Identifica la sessione tramite PPID
