# Hermes Tweet Plugin

Hermes Tweet porta workflow X/Twitter read-first in Claude Code e Hermes Agent tramite il plugin Hermes Tweet.

## Componenti inclusi

| Skill | Descrizione |
|-------|-------------|
| `hermes-tweet` | Ricerca X/Twitter, analisi post, bozze social e azioni approvate |

## Configurazione

1. Installa il plugin ufficiale da `https://github.com/Xquik-dev/hermes-tweet`.
2. Configura `XQUIK_API_KEY` nell'ambiente locale.
3. Lascia disattivate le azioni finche non servono.
4. Abilita le azioni solo con `HERMES_TWEET_ENABLE_ACTIONS=true`.

## Uso

Chiedi ricerche e bozze social in linguaggio naturale:

```text
Analizza i tweet recenti su questo argomento e prepara 3 bozze.
```

La skill privilegia lettura, analisi e bozze. Pubblicazione, reply, follow, like e retweet richiedono abilitazione esplicita e conferma dell'utente.

## Source

- Repository: `https://github.com/Xquik-dev/hermes-tweet`
- Licenza: MIT
