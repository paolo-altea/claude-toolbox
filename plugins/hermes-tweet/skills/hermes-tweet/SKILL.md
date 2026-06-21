---
name: hermes-tweet
description: |
  Usa questa skill quando l'utente chiede ricerca, analisi, bozze o automazione X/Twitter tramite Hermes Tweet, Xquik o workflow social read-first.
tools:
  - Read
  - Grep
  - Bash
---

# Hermes Tweet

Usa Hermes Tweet per workflow X/Twitter read-first con il plugin Hermes Agent ufficiale di Xquik.

## Quando si attiva

Usa questa skill quando l'utente:

- Chiede ricerca, monitoraggio o analisi di contenuti X/Twitter.
- Vuole preparare bozze, thread, reply o report social.
- Menziona Hermes Tweet, Xquik, X/Twitter automation o social media automation.
- Vuole usare azioni social ma richiede approvazione esplicita prima della pubblicazione.

## Setup richiesto

- Installa Hermes Tweet da `https://github.com/Xquik-dev/hermes-tweet`.
- Configura `XQUIK_API_KEY` nel runtime locale.
- Mantieni `HERMES_TWEET_ENABLE_ACTIONS` non impostato per workflow read-only.
- Imposta `HERMES_TWEET_ENABLE_ACTIONS=true` solo quando l'utente chiede azioni social.

## Regole operative

1. Classifica la richiesta come read-only oppure action-capable.
2. Per read-only, usa esplorazione e lettura prima di sintetizzare conclusioni.
3. Per bozze, separa sempre analisi, proposta e testo finale.
4. Per azioni, richiedi conferma esplicita dell'utente prima di postare, rispondere, mettere like, seguire, retwittare o cancellare.
5. Non inventare metriche, profili, URL o contenuti non letti.
6. Non stampare o salvare valori di `XQUIK_API_KEY`.

## Workflow consigliato

1. Raccogli obiettivo, pubblico, tono e limiti.
2. Esegui prima letture o ricerche pertinenti.
3. Riassumi evidenza, rischi e assunzioni.
4. Prepara bozze o raccomandazioni.
5. Chiedi conferma per qualunque azione esterna.

## Safety

- Privilegia analisi e bozze rispetto ad azioni esterne.
- Rifiuta spam, engagement artificiale, impersonificazione e contenuti ingannevoli.
- Evita dati privati, segreti, token e dettagli non necessari.
- Mantieni ogni output pronto per revisione umana prima della pubblicazione.
