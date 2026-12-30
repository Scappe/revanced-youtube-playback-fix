# YouTube ReVanced: i video si bloccano dopo 1 minuto o non partono

**Correzione non ufficiale e temporanea per YouTube ReVanced 20.40.45, quando i video non partono o si fermano dopo circa 45–60 secondi.** È un pacchetto di patch (`.rvp`) da aggiungere a ReVanced Manager con un solo link. Non servono PC né root.

🇬🇧 [English](README.md)

> Progetto non affiliato a ReVanced. Quando ReVanced pubblicherà una versione successiva alla v6.2.1 che include [!7018](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7018), usa quella ufficiale.

## È il tuo problema?

- I video partono, poi dopo circa un minuto caricano all'infinito o si bloccano.
- I video non partono, ma miniature, ricerca e anteprime funzionano.
- L'app YouTube originale funziona sullo stesso telefono.
- Cambiare client in *Falsifica i flussi video*, svuotare la cache o reinstallare non serve.
- Usi ReVanced Patches v6.2.1 o precedente.

## Installazione

1. **Aggiungi le patch.** In ReVanced Manager: **Patch** → **+** → aggiungi da URL e incolla:

   ```
   https://raw.githubusercontent.com/Scappe/revanced-youtube-playback-fix/main/patches.json
   ```

   Oppure scarica [il file `.rvp`](https://github.com/Scappe/revanced-youtube-playback-fix/raw/main/patches-6.2.1-playbackfix.2.rvp) e aggiungilo dalla memoria locale.
2. **Sblocca la selezione.** In Impostazioni → **Avanzate** attiva **Consenti di cambiare la selezione e le opzioni delle patch**.
3. **Applica di nuovo le patch a YouTube 20.40.45.** Serve l'APK originale (non un bundle, non l'app già modificata). In **Seleziona patch** usa **Deseleziona tutto tranne YouTube playback fix**. Devono risultare **61** patch. Se sono 122, deseleziona quelle ufficiali.
4. **Controlla un'impostazione.** In YouTube ReVanced: Impostazioni → ReVanced → Varie → Falsifica i flussi video → **Client predefinito: visionOS**. Riavvia l'app.

Tieni GmsCore (microG) alla versione 0.3.13.3.250932 o successiva. Qui non trovi APK di YouTube già modificati.

## Perché succede

YouTube interrompe dopo circa un minuto i flussi di alcuni client simulati (HTTP 403) e rifiuta la vecchia versione del client visionOS per alcuni utenti (HTTP 400). Se YouTube originale funziona sullo stesso telefono, di solito non dipende da connessione, batteria o GmsCore. Il pacchetto usa il ramo di sviluppo ufficiale di ReVanced più due correzioni non ancora integrate. Dettagli, autori e prove sono nel [README inglese](README.md#why-it-happens-and-what-changed).

Se funziona, o se non funziona, [apri una segnalazione](https://github.com/Scappe/revanced-youtube-playback-fix/issues) indicando telefono, versione di YouTube e minuto del blocco. Non segnalare a ReVanced i problemi di questa build.
