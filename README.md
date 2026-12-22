# sotto un’altra luce — prenotazioni

Teatro Giovanni Testori · Forlì · 27 e 28 febbraio 2027

**Progetto inizialmente in DEMO. Non utilizzare per prenotazioni reali.**
La locandina è incorporata nei due HTML. Non occorre Google Apps Script.

## 1. GitHub (il tuo repository)

Repository: https://github.com/vergora/prenotazioni-sotto-unaltra-luce

Scarica ed estrai lo ZIP. Carica i file contenuti nella cartella estratta mantenendo questa struttura:
```
README.md
public/
  index.html
  staff.html
  api.js
  layout.js
  config.js
  _headers
supabase/
  01_schema.sql
  02_test.sql
tests/
  demo.cjs
```
Non caricare lo ZIP come unico file: Cloudflare deve vedere public/index.html.
Mantieni il repository privato se possibile. Se contiene già altri file, crea un ramo
di prova (es. demo) o verifica prima di sovrascrivere. Non caricare mai dati personali,
password, export CSV, chiavi secret/service_role o credenziali email.
Per il primo test non serve Supabase: apri public/index.html e public/staff.html nello
stesso browser; alcune impostazioni browser impediscono a due pagine file:// di
condividere lo storage. In tal caso usa Cloudflare Pages per una demo omogenea.

## 2. Cloudflare Pages (hosting, piano Free)

Apri https://dash.cloudflare.com/ con l'account dell'APS.
Workers & Pages > Create application > Pages > Connect to Git (le etichette possono variare).
Autorizza l'app Cloudflare per il solo repository indicato. Seleziona ramo DEMO
o main (solo quando contiene esclusivamente la versione dimostrativa).
Framework preset: None; Build command: vuoto; Build output directory: public.
Deploy e apri il nuovo URL pages.dev. Questo è un sito demo pubblico: il codice
non consente dati reali. In area riservata apri Amministratore, Componente 1 o 2.
La demo usa localStorage per dati fittizi, NON è un sistema multiutente sicuro,
non sincronizza browser o dispositivi e non invia email. Azzera demo cancella
solo le prove memorizzate su quel browser.
GitHub è il repository, non il servizio di hosting operativo. Non usare GitHub
Pages per vendere biglietti o inviare credenziali.

## 3. Supabase (dopo il test grafico)

Crea un progetto Free su https://supabase.com/dashboard, scegli una regione UE.
Dal SQL Editor esegui il contenuto di supabase/01_schema.sql una sola volta.
Deve risultare 279. Default CLOSED. Esegui supabase/02_test.sql: controllo prezzi,
posti, conflitti, replica e idempotenza con ROLLBACK, nessun invio.
La sintassi SQL non è stata eseguita in un server PostgreSQL in fase di generazione;
se qualcosa fallisce, fermati e riportami l'errore esatto, senza dati segreti.

Da Authentication > Providers/Sign In: abilita email/password, disabilita
registrazione pubblica (Allow new users to sign up OFF) e configura gli utenti
tramite Dashboard > Authentication > Users. Crea prima utenti fittizi di test.
Ogni componente ottiene il proprio account, password iniziale unica e robusta,
da consegnare privatamente. Non condividere account; configurare MFA e relativi
controlli di accesso prima dell'uso reale se necessario. L'accesso web qui usa
email/password e un token in memoria; il logout e scadenza terminano la sessione.
Dal SQL Editor associa ogni UUID (dalla scheda Users) a ruolo e nome pubblico:
```sql
insert into luce.staff(id,name,role) values
 ('UUID-DA-SOSTITUIRE','Amministratore','ADMIN');
-- Ripetere per ogni componente, usando il suo UUID e nome pubblico:
-- insert into luce.staff(id,name,role) values ('UUID','Nome','MEMBER');
```
Per revoca: update luce.staff set active=false where id='UUID'; l'azione non
annulla prenotazioni. L'amministratore può riassegnarle.
Non aggiungere policy permissive alle tabelle private.

Project Settings > API Keys: copia Project URL e **Publishable key sb_publishable_...**
nel file public/config.js:
```js
window.LUCE_CONFIG = {
  mode: 'supabase',
  supabaseUrl: 'https://IL-TUO-PROGETTO.supabase.co',
  publishableKey: 'sb_publishable_INSERISCI_LA_TUA_CHIAVE'
};
```
Non usare la chiave secret o service_role. Il file è pubblico: publishable key
permette soltanto le operazioni consentite dal database. Le tabelle sono in
schema privato e le RPC sono concesse selettivamente.
Commit su ramo demo, Cloudflare aggiorna il sito. A questo punto CLOSED.

## 4. Collaudo con database vero (solo dati fittizi)

Nel SQL Editor:
```sql
update luce.settings set mode='TEST' where id=1;
```
L’app permette esclusivamente nome Demo, email demo@example.invalid e telefono
vuoto. Non accetta bonifico se non configurato. Prova dalle due finestre:
- A-1-1 e A-1-3, un intero e un ridotto: 27 €.
- Stesso posto, stessa replica da un altro browser: errore.
- Stesso posto, altra replica: ammesso.
- Staff: verificare accessi separati (componente 1 vs 2), incasso, annullamento,
  ritiro, export CSV; tentativi di accesso anonimo, dati reali in TEST, prezzo
  manipolato e richiesta ripetuta.
- Provare il link personale /?ref=UUID senza inserirvi token o password.
- Chiudere e cancellare SOLO i test (su archivio chiuso):
```sql
update luce.settings set mode='CLOSED' where id=1;
-- Se e solo se confermato che si tratta di archivio di prova:
delete from luce.movements where booking in (select id from luce.bookings where is_test);
delete from luce.bookings where is_test; -- posti liberati tramite FK CASCADE
```

## 5. Funzioni mancanti / apertura

L'email automatica è ancora da integrare con un servizio email transazionale
(es. Resend o altro), mittente verificato, quote gratuite da verificare.
Il DB conserva lo stato DA_INVIARE e il codice viene mostrato a schermo.
NON promettere email automatiche già funzionanti: configurazione successiva.
Nessun pagamento online; modalità in teatro o istruzioni bonifico esterno.
Piantina ricostruita dalla disposizione delle celle del foglio condiviso: 19 file, 279 posti (68+68+68+75), A/B anteriori, C/D posteriori; pari a destra, dispari a sinistra guardando il palco. Fila 19 solo pari 2–14. Confermare orientamento e denominazione settori con il teatro prima di aprire. Nessun nominativo, pagamento, stato o prenotazione precedente importato.
Il ridotto si dichiara e va verificato dallo staff in sede di emissione biglietti.
Il sito non è una biglietteria fiscale. Per il bonifico anticipato occorre prima
verificare procedura con SIAE/commercialista. Non memorizzare carte.

Prima di OPEN: verificare reale disponibilità dei posti, ruoli, protezioni
anti-abuso (CAPTCHA/verifica contatto non ancora implementati), backup, privacy,
tempi di conservazione, condizioni di prenotazione, email, sicurezza e conformità.
Rate limit 8 posti, 3 richieste/ora per email, 50/ora complessive e honeypot sono
solo protezioni di base; un attore malevolo potrebbe occupare molti posti.
Configurare l'APS (denominazione, sede, CF/PIVA, recapiti) e link HTTPS alle
pagine privacy, condizioni e iscrizione soci. Esempio SQL DA PERSONALIZZARE
in Dashboard (non nel repository):
```sql
update luce.settings set
 organizer='DATI UFFICIALI APS',
 privacy='https://URL-REALE-INFORMATIVA',
 terms='https://URL-REALE-CONDIZIONI',
 membership='https://URL-REALE-ADESIONI',
 bank_enabled=false
where id=1;
```
Dopo tutte le verifiche, se si decide di attivare il bonifico, configurare
bank_beneficiary, bank_iban e bank_enabled=true dalla Dashboard. L'IBAN italiano
è controllato formalmente, ma la titolarità va verificata. Non scrivere mai
IBAN fittizi in produzione. L'apertura richiede eventuali prenotazioni TEST
rimosse; modo OPEN è inoltre bloccato da production_ready=false. Non cambiare questo
flag finché email, anti-abuso, privacy, ruoli e collaudo non sono completati.
L'apertura definitiva è un passaggio separato, non incluso in questa demo.
Per chiudere: update luce.settings set mode='CLOSED' where id=1;

## 6. Google Sites

Inserisci > Incorpora > URL, copia l'URL pages.dev, imposta altezza e provalo
su mobile. In alternativa pulsante "Prenota i tuoi posti" che apre l'app.
Il pannello staff va aperto separatamente su /staff.html, protetto da
frame-ancestors 'none'. Non incorporare staff in Google Sites.
Non pubblicare Google Sites con un ambiente di demo senza indicarlo chiaramente.
I piani Free hanno limiti e possono cambiare; Supabase può sospendere il progetto
dopo inattività. Monitorare e riattivare prima dello spettacolo.

Documentazione ufficiale:
https://developers.cloudflare.com/pages/get-started/git-integration/
https://developers.cloudflare.com/pages/configuration/build-configuration/
https://supabase.com/docs/guides/database/functions
https://supabase.com/docs/guides/getting-started/api-keys
https://supabase.com/docs/guides/platform/free-project-pausing
https://support.google.com/sites/answer/90569
