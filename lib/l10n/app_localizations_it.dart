// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Pixel Nonogram';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get commonSave => 'Salva';

  @override
  String nonogramDashboardContinueLevel(int level) {
    return 'Livello $level';
  }

  @override
  String get nonogramDashboardProgressSectionTitle => 'I tuoi progressi';

  @override
  String get nonogramDashboardStatCompleted => 'Completati';

  @override
  String get nonogramGuideIntro =>
      'I nonogrammi sono rompicapi logici con regole semplici e soluzioni impegnative. Lo scopo è svelare immagini nascoste riempiendo le caselle in base ai numeri a lato della griglia.';

  @override
  String get nonogramGuideMethodDivisionDesc =>
      'Se unire due pezzi pieni creerebbe un blocco più grande del numero più alto, la casella tra loro deve essere vuota. Segnala con una X per separarli.';

  @override
  String get nonogramGuideMethodDivisionTitle => '5. Divisione';

  @override
  String get nonogramGuideMethodDoublePositioningDesc =>
      'A volte una casella piena può appartenere solo a uno o due dei numeri. Prova ogni possibilità: le caselle che restano vuote in tutte ricevono una X.';

  @override
  String get nonogramGuideMethodDoublePositioningTitle =>
      '6. Doppio posizionamento';

  @override
  String get nonogramGuideMethodInaccessibilityDesc =>
      'Le caselle che nessun blocco può raggiungere sono vuote. Prova ogni blocco nelle sue posizioni estreme attorno alle caselle piene; tutto ciò che resta fuori riceve una X.';

  @override
  String get nonogramGuideMethodInaccessibilityTitle => '3. Inaccessibilità';

  @override
  String get nonogramGuideMethodNotFitDesc =>
      'Uno spazio tra X (o tra una X e il bordo) più corto di ogni numero che potrebbe andarci non può contenere blocchi: segnalo con X.';

  @override
  String get nonogramGuideMethodNotFitTitle => '4. Non ci sta';

  @override
  String get nonogramGuideMethodSuperpositionMultiDesc =>
      'Con più numeri, spingi tutto il gruppo a sinistra (lasciando una casella vuota tra i blocchi), poi a destra. Se lo stesso blocco copre una casella in entrambe le posizioni, quella casella è piena. Trucco: somma numeri e spazi; ciò che avanza è quanto può spostarsi ogni blocco.';

  @override
  String get nonogramGuideMethodSuperpositionMultiTitle =>
      'Sovrapposizione (più indizi)';

  @override
  String get nonogramGuideMethodSuperpositionSimpleDesc =>
      'Se un numero supera metà della sua linea, una parte è sempre piena. Immagina il blocco spinto tutto a sinistra, poi tutto a destra: le caselle coperte entrambe le volte sono sicure. Esempio: 7 su 10 caselle riempie sempre le 4 centrali.';

  @override
  String get nonogramGuideMethodSuperpositionSimpleTitle =>
      'Sovrapposizione (un indizio)';

  @override
  String get nonogramGuideMethodWallPushingDesc =>
      'Una casella piena vicino al bordo limita dove può stare il suo blocco. Il blocco non può uscire dal bordo, quindi deve estendersi dall\'altra parte. Esempio: 5 con la 4ª casella piena: anche spinto contro il bordo sinistro, il blocco copre ancora la 5ª.';

  @override
  String get nonogramGuideMethodWallPushingTitle => '2. Spingere via dai bordi';

  @override
  String get nonogramGuideRuleDesc =>
      'Ogni numero rappresenta un blocco continuo di caselle piene in quella riga o colonna. Se ci sono più numeri, rappresentano blocchi separati, e ogni blocco deve essere separato dal successivo da almeno una casella vuota. Per esempio, 3 1 significa un blocco di 3 caselle piene, poi almeno 1 casella vuota, poi un blocco di 1 casella piena.';

  @override
  String get nonogramGuideRuleTitle => 'Regola base: cosa significano i numeri';

  @override
  String get nonogramGuideTitle => 'Tecniche per risolvere i nonogrammi';

  @override
  String nonogramHistoryCompletedOn(String date) {
    return 'Completato il $date';
  }

  @override
  String get nonogramHistoryDetailNotFound =>
      'Dettagli del livello non trovati.';

  @override
  String get nonogramHistoryEmpty => 'Nessun livello completato finora.';

  @override
  String nonogramHistoryLevel(int n) {
    return 'Livello $n';
  }

  @override
  String get nonogramHistoryTitle => 'Risultati';

  @override
  String get nonogramPlayActionNextLevelFixed => 'Livello successivo';

  @override
  String get nonogramPlayActionShowClues => 'Mostra indizi';

  @override
  String nonogramPlayCompletionMessage(int level) {
    return 'Complimenti! Hai completato il livello $level.';
  }

  @override
  String get nonogramPlayCompletionTitle => 'Rompicapo risolto!';

  @override
  String nonogramPlayDurationFormat(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String nonogramPlayHintLabel(int count) {
    return 'Aiuto ($count)';
  }

  @override
  String get nonogramPlayNoNextLevelToast =>
      'Non c\'è ancora un livello successivo.';

  @override
  String get nonogramPlayPageTitle => 'Nonogramma';

  @override
  String get nonogramSettingsTitle => 'Impostazioni';

  @override
  String get nonogramDashboardContinueNext => 'Prossima sfida';

  @override
  String get nonogramDashboardPlay => 'Gioca';

  @override
  String get nonogramDashboardResumeAction => 'Continua';

  @override
  String get nonogramDashboardInProgressBadge => 'In corso';

  @override
  String nonogramDashboardDifficulty(String value) {
    return 'Difficoltà $value';
  }

  @override
  String nonogramDashboardSolvedOfTotal(int completed, int total) {
    return '$completed rompicapi risolti su $total';
  }

  @override
  String get nonogramDashboardStatFastest => 'Più veloce';

  @override
  String get nonogramDashboardStatTotalTime => 'Tempo totale';

  @override
  String get nonogramDashboardRecentTitle => 'Risolti di recente';

  @override
  String get nonogramDashboardSeeAll => 'Vedi tutti';

  @override
  String get nonogramDashboardRecentEmpty =>
      'Risolvi il tuo primo rompicapo per iniziare la tua collezione di immagini.';

  @override
  String get nonogramDashboardAllDoneTitle => 'Tutti i rompicapi risolti!';

  @override
  String nonogramDashboardAllDoneDesc(int total) {
    return 'Hai completato tutti i $total rompicapi. Nuovi rompicapi arriveranno con il prossimo aggiornamento.';
  }

  @override
  String nonogramDurationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String nonogramHistoryBestTime(String time) {
    return 'Record $time';
  }

  @override
  String get nonogramPlayActionDashboard => 'Home';

  @override
  String get appThemeTitle => 'Aspetto';

  @override
  String get appThemeLight => 'Chiaro';

  @override
  String get appThemeDark => 'Scuro';

  @override
  String get nonogramPlayModeFill => 'Modalità riempimento';

  @override
  String get nonogramPlayModeMark => 'Modalità X';

  @override
  String get nonogramSettingsRestart => 'Ricomincia questo livello';

  @override
  String get nonogramSettingsRestartConfirmTitle =>
      'Ricominciare questo livello?';

  @override
  String get nonogramSettingsRestartConfirmMessage =>
      'Tutte le caselle che hai riempito o segnato verranno cancellate. Le caselle con la stella (aperte con gli aiuti o la bacchetta) restano.';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get nonogramSettingsRestartConfirm => 'Ricomincia';

  @override
  String get nonogramTutorialTitle => 'Guida per principianti';

  @override
  String get nonogramTutorialSkip => 'Salta';

  @override
  String get nonogramTutorialWelcomeTitle => 'Benvenuto in Pixel Nonogram!';

  @override
  String get nonogramTutorialWelcome =>
      'Impariamo le regole di base con un piccolo rompicapo 5×5.';

  @override
  String get nonogramTutorialInfoFree =>
      'Gratis: tutti i livelli sono sbloccati.';

  @override
  String get nonogramTutorialInfoAds =>
      'Puoi guardare una pubblicità (facoltativa) per avere suggerimenti e bacchette in più. A volte c\'è una pubblicità tra un livello e l\'altro.';

  @override
  String get nonogramTutorialInfoPremium =>
      'Un acquisto una tantum elimina le pubblicità tra i livelli e aggiunge suggerimenti e bacchette del giorno a ogni check-in.';

  @override
  String get nonogramTutorialStart => 'Inizia';

  @override
  String get nonogramTutorialSwitchToFill =>
      'I rompicapi si risolvono riempiendo le caselle. Tocca il pulsante qui sotto per passare alla modalità riempimento.';

  @override
  String get nonogramTutorialClueIsCount =>
      'Il numero indica quante caselle della riga sono piene. Questa riga ne ha 5, quindi riempile tutte!';

  @override
  String get nonogramTutorialDragNote =>
      'Suggerimento: puoi trascinare il dito lungo la riga per riempirla in un colpo.';

  @override
  String get nonogramTutorialEdgeCell =>
      'L\'ultima casella è già piena. Il blocco da 4 deve includerla, quindi c\'è un solo modo di posizionarlo: riempi le 3 caselle alla sua sinistra.';

  @override
  String get nonogramTutorialMultipleClues =>
      'Più numeri significano più blocchi, con almeno una casella vuota tra loro. 2 2 entra in queste 5 caselle in un solo modo.';

  @override
  String get nonogramTutorialClueOrder =>
      'Anche l\'ordine conta: 3 1 significa che prima viene il blocco da 3 e poi quello da 1.';

  @override
  String get nonogramTutorialColumns =>
      'Anche le colonne hanno numeri, letti dall\'alto in basso. Passa alla modalità X per segnare le caselle che devono restare vuote.';

  @override
  String get nonogramTutorialMarkEmpty =>
      'Le colonne con ✓ hanno già tutte le loro caselle. Segna con una X le caselle vuote rimaste.';

  @override
  String get nonogramTutorialOneCellLeft =>
      'All\'1 dell\'ultima riga resta ormai un solo posto. Torna alla modalità riempimento.';

  @override
  String get nonogramTutorialFinish =>
      'Riempi l\'ultima casella per completare il rompicapo!';

  @override
  String get nonogramTutorialDoneTitle => 'Ben fatto!';

  @override
  String get nonogramTutorialDone =>
      'Sei pronto! Nei rompicapi grandi, trascina con due dita (o dallo spazio vuoto fuori dalla griglia) per spostare il tabellone; l\'app te lo ricorderà al tuo primo rompicapo grande.';

  @override
  String get nonogramTutorialShowTechniques =>
      'Vedi le tecniche di risoluzione';

  @override
  String get nonogramTutorialPlay => 'Inizia a giocare';

  @override
  String get nonogramGuideTutorialCardTitle => 'Impara giocando';

  @override
  String get nonogramGuideTutorialCardDesc =>
      'Impara regole, comandi e principali tecniche di risoluzione passo dopo passo, giocando.';

  @override
  String get nonogramGuideRoutineTitle => 'Da dove iniziare';

  @override
  String get nonogramGuideRoutineTip1 =>
      'Parti dai numeri grandi. Se un numero supera metà della sua linea, una parte è già certa (vedi la tecnica 1 più sotto).';

  @override
  String get nonogramGuideRoutineTip2 =>
      'Risolvi prima le righe facili: 0 significa che tutta la riga è vuota, e se i numeri più uno spazio tra ciascuno danno la lunghezza della riga, c\'è un solo modo.';

  @override
  String get nonogramGuideRoutineTip3 =>
      'Segna con una X le caselle che sai essere vuote. Una X è utile quanto una casella piena.';

  @override
  String get nonogramGuideRoutineTip4 =>
      'Alterna tra righe e colonne. Ogni casella risolta è un nuovo indizio per la linea che la incrocia.';

  @override
  String get nonogramGuideRoutineTip5 =>
      'Non tirare mai a indovinare. Se sei bloccato, cerca la linea con meno caselle sconosciute o usa un suggerimento.';

  @override
  String nonogramGuideExample(int number) {
    return 'Esempio $number';
  }

  @override
  String get nonogramGuideExampleSingle => 'Esempio';

  @override
  String get nonogramGuideLegendTitle => 'Come leggere le figure';

  @override
  String get nonogramGuideLegendFilled => 'Casella piena';

  @override
  String get nonogramGuideLegendTrial => 'Prova di posizione del blocco';

  @override
  String get nonogramGuideLegendCross => 'Casella vuota (X)';

  @override
  String get nonogramGuideLegendResult => 'Cosa se ne deduce';

  @override
  String get nonogramGuideMethodLineDoneTitle => 'Linee completate';

  @override
  String get nonogramGuideMethodLineDoneDesc =>
      'Quando tutti i blocchi di una linea sono al loro posto, tutte le altre caselle sono vuote: segnale con una X. Una linea con il numero 0 è vuota fin dall\'inizio.';

  @override
  String get nonogramPlayInfoHide => 'Nascondi info livello';

  @override
  String get nonogramPlayWandLabel => 'Bacchetta magica';

  @override
  String get nonogramPlayUndo => 'Annulla';

  @override
  String get nonogramPlayDragTip =>
      'Trascina il dito sulle caselle per riempirne diverse in una volta.';

  @override
  String get nonogramPlayWandSelectPrompt =>
      'Tocca gli indizi della riga o colonna da svelare';

  @override
  String get nonogramPlayWandRowSolved =>
      'Questa riga è già corretta. Scegli un\'altra riga o colonna.';

  @override
  String get nonogramPlayWandColSolved =>
      'Questa colonna è già corretta. Scegli un\'altra riga o colonna.';

  @override
  String get nonogramSettingsControlsGuide => 'Guida ai comandi';

  @override
  String get nonogramCoachSkip => 'Salta';

  @override
  String get nonogramCoachNext => 'Avanti';

  @override
  String get nonogramCoachDone => 'Ho capito';

  @override
  String nonogramCoachStep(int current, int total) {
    return '$current/$total';
  }

  @override
  String get nonogramCoachHintTitle => 'Aiuto';

  @override
  String get nonogramCoachHintBody =>
      'Riempie per te 5 caselle corrette (caselle che dovrebbero essere piene ma non lo sono ancora), scelte a caso su tutto il tabellone. Ricevono una stella: non si possono modificare e restano anche se ricominci. Ne hai 3 per rompicapo.';

  @override
  String get nonogramCoachWandTitle => 'Bacchetta magica';

  @override
  String get nonogramCoachWandBody =>
      'Tocca la bacchetta, poi gli indizi di una riga o colonna qualsiasi: la soluzione dell\'intera linea viene svelata e segnata con una stella, che resta anche se ricominci. Ne hai 1 per rompicapo.';

  @override
  String get nonogramCoachModeTitle => 'Riempi o X';

  @override
  String get nonogramCoachModeBody =>
      'Scegli cosa fa un tocco: riempire la casella o segnarla con una X per ricordare che è vuota. Tocca il pulsante per cambiare.';

  @override
  String get nonogramCoachDragTitle => 'Trascina per riempire più caselle';

  @override
  String get nonogramCoachDragBody =>
      'Metti il dito su una casella e fallo scorrere sulle altre: ogni casella che attraversi viene riempita (o segnata con una X in modalità X) in un colpo solo. Partendo da una casella piena, invece, svuoti quelle che attraversi.';

  @override
  String get nonogramCoachLongPressTitle => 'Tieni premuto per l\'opposto';

  @override
  String get nonogramCoachLongPressBody =>
      'Tieni premuta una casella per fare l\'opposto della modalità attuale: X mentre riempi, riempire mentre segni. Una breve vibrazione indica che è fatto e puoi lasciare.';

  @override
  String get nonogramCoachRotateTitle => 'Modalità orizzontale';

  @override
  String get nonogramCoachRotateBody =>
      'Tocca per ruotare la griglia in orizzontale, comodo per i puzzle larghi; i pulsanti si spostano ai lati. Tocca di nuovo per tornare in verticale.';

  @override
  String get nonogramCoachScrollTitle => 'Muoversi nei rompicapi grandi';

  @override
  String get nonogramCoachScrollBody =>
      'I rompicapi grandi non entrano nello schermo: trascina con due dita, o dallo spazio vuoto fuori dalla griglia, per spostare il tabellone. Trascina sugli indizi per vedere i numeri nascosti (il \"+N\" nell\'angolo indica quanti sono).';

  @override
  String get nonogramTutorialRulesDoneTitle => 'Conosci le regole!';

  @override
  String get nonogramTutorialRulesDone =>
      'Ora esercitiamoci con comandi e aiuti su un altro rompicapo: trascinare per riempire in fretta, tenere premuto per segnare, gli aiuti e la bacchetta magica.';

  @override
  String get nonogramTutorialContinue => 'Continua';

  @override
  String get nonogramTutorialLater => 'Più tardi, gioca e basta';

  @override
  String get nonogramTutorialDragRow =>
      'Suggerimento: trascina il dito sulle caselle per riempirle in un colpo solo. La riga in alto ne ha 5, quindi trascina su tutta la riga!';

  @override
  String get nonogramTutorialLongPressMark =>
      '1 1 1 entra esattamente in queste 5 caselle, quindi la 2ª e la 4ª casella devono essere vuote. Non serve cambiare modalità: tieni premuta ciascuna per segnarla con una X. Una breve vibrazione indica che è fatto.';

  @override
  String get nonogramTutorialUseHint =>
      'Bloccato? Tocca il pulsante Aiuto e l\'app riempie a caso 5 caselle corrette. Ne hai 3 per rompicapo.';

  @override
  String get nonogramTutorialActivateWand =>
      'L\'aiuto ha riempito 5 caselle segnate con una stella: sono bloccate e restano anche se ricominci. Per svelare un\'intera riga o colonna a tua scelta, usa la bacchetta magica: tocca il pulsante della bacchetta.';

  @override
  String get nonogramTutorialPickWandLine =>
      'Ora tocca gli indizi della riga in basso per svelarla. Hai 1 bacchetta per rompicapo.';

  @override
  String get nonogramTutorialFinishTools =>
      'Riempi le caselle rimaste per finire. Trascina lungo una colonna per riempire più in fretta.';

  @override
  String get nonogramTutorialToolsDoneTitle => 'Comandi imparati!';

  @override
  String get nonogramTutorialToolsDone =>
      'I puzzle veri sono più grandi e la maggior parte delle righe non si risolve a colpo d\'occhio. Ora impara le tecniche di risoluzione su un puzzle 8×8.';

  @override
  String get nonogramTutorialOverlapSingle =>
      'Cerca prima i numeri grandi. Il 6 sta in queste 8 caselle in 3 modi, e ognuno lampeggia a turno. Le caselle accese in tutti i modi sono sicure: riempi le 4 nella cornice gialla.';

  @override
  String get nonogramTutorialOverlapMulti =>
      'Lo stesso con più numeri: 3 3 richiede almeno 7 caselle (3 + spazio + 3), quindi sta in soli 3 modi. Riempi le caselle accese in tutti e 3.';

  @override
  String get nonogramTutorialFullRow =>
      '8 su 8 caselle: tutta la riga è piena. Trascina il dito lungo la riga.';

  @override
  String get nonogramTutorialZeroRow =>
      '0 significa che la riga non ha nessuna casella piena. Passa alla modalità X.';

  @override
  String get nonogramTutorialMarkZeroRow =>
      'Segna con una X tutta l\'ultima riga. Le X contano: mostrano alle colonne dove i blocchi non possono stare.';

  @override
  String get nonogramTutorialOutOfReach =>
      'Ora le colonne. La colonna 2 è un blocco da 3 che deve coprire le sue 2 caselle piene, quindi sta in soli 2 modi. Le caselle mai accese sono irraggiungibili: segnale con una X, e lo stesso nella colonna 7.';

  @override
  String get nonogramTutorialBackToFill =>
      'Guarda la colonna 3: le servono 7 caselle. Torna alla modalità riempi.';

  @override
  String get nonogramTutorialExactSpace =>
      'La X in fondo lascia esattamente 7 caselle per il 7, quindi riempile tutte. La colonna 6 funziona allo stesso modo.';

  @override
  String get nonogramTutorialFinishTechniques =>
      'Ecco il metodo: risolvi quello che puoi nelle righe, poi nelle colonne, e ripeti. Finisci il fungo da solo!';

  @override
  String get nonogramPlayHintNothingToFill =>
      'Tutte le caselle da riempire sono già piene. Controlla se ci sono caselle piene di troppo.';

  @override
  String get settingsSound => 'Suoni';

  @override
  String get settingsLicenses => 'Licenze';

  @override
  String get meMoreGames => 'Altri giochi di chauvb.dev';

  @override
  String get licensesTitle => 'Licenze';

  @override
  String get licensesLevelArtHeading => 'Rompicapi';

  @override
  String get licensesLevelArtIntro =>
      'I rompicapi provengono da queste fonti. I set di icone sono stati ridotti, convertiti in bianco e nero e modificati perché ogni rompicapo sia risolvibile; le raccolte di nonogrammi sono usate così come sono.';

  @override
  String get licensesFontHeading => 'Carattere';

  @override
  String get licensesSoftwareButton => 'Licenze del software open source';

  @override
  String licensesBy(String author) {
    return 'Di $author';
  }

  @override
  String licensesLevelCount(int count) {
    return '$count rompicapi';
  }

  @override
  String get adRewardNotReady =>
      'L\'annuncio non è ancora pronto. Riprova tra qualche minuto.';

  @override
  String get settingsAdPrivacy => 'Privacy degli annunci';

  @override
  String get ratingTitle => 'Ti piace Pixel Nonogram?';

  @override
  String get ratingMessage => 'Tocca una stella per valutare il gioco.';

  @override
  String get ratingLater => 'Più tardi';

  @override
  String get ratingSubmit => 'Invia';

  @override
  String get ratingThanks =>
      'Grazie per il tuo feedback! Continueremo a migliorare il gioco.';

  @override
  String ratingStarLabel(int count) {
    return '$count stelle';
  }

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Lingua del dispositivo';

  @override
  String get premiumTitle => 'Gioca senza pubblicità';

  @override
  String get premiumBenefitNoAds => 'Niente più pubblicità tra i livelli';

  @override
  String get premiumBenefitDaily =>
      '2 suggerimenti e 1 bacchetta magica ogni giorno in cui segni la presenza';

  @override
  String premiumBuy(String price) {
    return 'Acquista · $price';
  }

  @override
  String get premiumOneTime => 'Pagamento unico tramite Google Play';

  @override
  String get premiumActiveTitle => 'Pacchetto senza pubblicità attivo';

  @override
  String get premiumActiveDaily =>
      'Segna la presenza ogni giorno per ricevere 2 suggerimenti e 1 bacchetta magica per quel giorno.';

  @override
  String get premiumPurchased =>
      'Grazie! La pubblicità tra i livelli è disattivata.';

  @override
  String get premiumPending =>
      'Il pagamento è in sospeso. Il pacchetto si attiverà appena verrà completato.';

  @override
  String get premiumFailed => 'L\'acquisto non è andato a buon fine. Riprova.';

  @override
  String get checkInTitle => 'Presenza giornaliera';

  @override
  String get checkInAction => 'Segna presenza';

  @override
  String get checkInCheckedIn => 'Presenza segnata!';

  @override
  String checkInReceived(String rewards) {
    return 'Hai ricevuto $rewards.';
  }

  @override
  String rewardHints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suggerimenti',
      one: '1 suggerimento',
    );
    return '$_temp0';
  }

  @override
  String rewardWands(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bacchette magiche',
      one: '1 bacchetta magica',
    );
    return '$_temp0';
  }

  @override
  String rewardTodayOnly(String reward) {
    return '$reward (solo oggi)';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navMe => 'Io';

  @override
  String get meHelp => 'Aiuto';

  @override
  String get meMore => 'Altro';

  @override
  String get checkInTodayButton => 'Segna la presenza di oggi';

  @override
  String get checkInGiftToday => 'Oggi c\'è un regalo!';

  @override
  String get checkInGiftCollect => 'Ritira';

  @override
  String get checkInGiftDouble => 'Ritira x2';

  @override
  String checkInStreakTitle(int count) {
    return 'Serie di $count giorni';
  }

  @override
  String checkInStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String checkInStreakMakeUp(int missed, String days) {
    String _temp0 = intl.Intl.pluralLogic(
      missed,
      locale: localeName,
      other: '$missed giorni persi',
      one: '1 giorno perso',
    );
    return 'Recupera $_temp0 per portare la serie a $days';
  }

  @override
  String get checkInStreakKeepGoing =>
      'Fai check-in ogni giorno per mantenere la serie';

  @override
  String get checkInStreakAllDone =>
      'Hai ottenuto tutti i regali della serie di questo mese!';

  @override
  String checkInStreakDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count giorni per un regalo',
      one: 'Ancora 1 giorno per un regalo',
    );
    return '$_temp0';
  }

  @override
  String get checkInLegendChecked => 'Fatto';

  @override
  String get checkInLegendMissed => 'Perso';

  @override
  String get checkInLegendFuture => 'In arrivo';

  @override
  String checkInGiftStreak(int count) {
    return 'Regalo per serie di $count giorni';
  }

  @override
  String checkInMakeUpTitle(String date) {
    return 'Recuperare il $date?';
  }

  @override
  String get checkInMakeUpBody =>
      'Guarda una breve pubblicità per recuperare questo giorno. La tua serie verrà ricollegata.';

  @override
  String get checkInMakeUpWatch => 'Guarda pubblicità';

  @override
  String checkInMadeUp(String date) {
    return '$date recuperato';
  }

  @override
  String dashboardDailyReminder(String rewards, String time) {
    return 'Ti restano $rewards che scadono tra $time. Usali ora per non sprecarli.';
  }

  @override
  String get premiumViewBenefits => 'Vedi i vantaggi';

  @override
  String get premiumBenefitsTitle => 'Vantaggi del pacchetto';

  @override
  String get premiumBenefitsTagline =>
      'Acquista una volta per rimuovere la pubblicità tra i livelli e ricevere ricompense di aiuto ogni giorno, per sempre sul tuo account.';

  @override
  String get premiumBenefitsOneTime => 'pagamento unico';

  @override
  String get premiumWhatYouGet => 'Cosa ottieni';

  @override
  String get premiumPerkNoAdsTitle => 'Niente pubblicità tra i livelli';

  @override
  String get premiumPerkNoAdsBody =>
      'Niente più pubblicità a schermo intero tra un puzzle e l\'altro. Passa da un livello al successivo senza interruzioni.';

  @override
  String get premiumPerkDailyTitle => 'Ricompense giornaliere di presenza';

  @override
  String get premiumPerkDailyBody =>
      'Ogni presenza ti dà 2 suggerimenti extra e 1 bacchetta magica per quel giorno, oltre alle solite ricompense dei traguardi.';

  @override
  String get premiumItemsTitle => 'Cosa fanno gli aiuti';

  @override
  String get powerUpHintName => 'Suggerimento';

  @override
  String get powerUpHintTagline => 'Rivela una casella corretta che scegli tu';

  @override
  String get powerUpHintDesc =>
      'Tocca la lampadina, poi scegli il punto su cui sei incerto. L\'app riempie una casella corretta (piena o segnata come vuota) per sbloccarti.';

  @override
  String get powerUpWandName => 'Bacchetta magica';

  @override
  String get powerUpWandTagline => 'Risolve un\'intera riga o colonna';

  @override
  String get powerUpWandDesc =>
      'Tocca la bacchetta per attivare la modalità selezione, poi tocca i numeri indizio di una riga o colonna. L\'app rivela l\'intera riga o colonna. Più potente di un suggerimento su una singola casella.';

  @override
  String get powerUpStatesTitle => 'L\'icona indica il tipo di utilizzo';

  @override
  String get powerUpStatesLead =>
      'Il numero nell\'angolo è il totale degli utilizzi rimasti. Un utilizzo a tempo limitato rende l\'icona dorata con un piccolo orologio:';

  @override
  String get powerUpTimeLimited => 'A tempo limitato';

  @override
  String get powerUpTimeLimitedDesc =>
      'Icona dorata con orologio. Dalla ricompensa giornaliera di presenza del pacchetto. Scade alla fine della giornata.';

  @override
  String get powerUpPermanent => 'Permanente';

  @override
  String get powerUpPermanentDesc =>
      'Icona normale con badge blu. Utilizzi dei traguardi e iniziali. Non scadono mai.';

  @override
  String get powerUpSpendOrderTitle => 'Quali utilizzi si consumano per primi?';

  @override
  String get powerUpSpendOrderHeading =>
      'Gli utilizzi a tempo limitato si consumano per primi';

  @override
  String get powerUpSpendOrderBody =>
      'Gli utilizzi giornalieri scadono alla fine della giornata, quindi un suggerimento o una bacchetta consuma prima gli utilizzi giornalieri e usa quelli permanenti solo quando i giornalieri finiscono. Niente va sprecato.';

  @override
  String get powerUpSpendDaily => 'Utilizzi giornalieri';

  @override
  String get powerUpSpendPermanent => 'Utilizzi permanenti';

  @override
  String get premiumBenefitsFootnote =>
      'Gli utilizzi giornalieri non passano al giorno successivo. Le ricompense dei traguardi sono utilizzi permanenti e si accumulano normalmente.';

  @override
  String dashboardDailyReminderBoth(String hints, String wands) {
    return '$hints e $wands';
  }

  @override
  String get playClockPause => 'Metti in pausa il timer';

  @override
  String get playClockResume => 'Riprendi';

  @override
  String get playClockPausedTitle => 'In pausa';

  @override
  String get playClockPausedBody =>
      'Lo schema è nascosto mentre il timer è in pausa. Il timer si ferma anche da solo quando esci dal puzzle o chiudi l\'app.';

  @override
  String get settingsShowClock => 'Mostra timer';

  @override
  String nonogramFinaleTitle(int total) {
    return 'Hai risolto tutti i $total rompicapi!';
  }

  @override
  String get nonogramFinaleSubtitle =>
      'Ogni immagine disponibile è completata.';

  @override
  String nonogramFinaleCollectionCaption(int total) {
    return 'La tua collezione di $total immagini';
  }

  @override
  String nonogramFinaleTotalTime(String time) {
    return '$time in totale';
  }

  @override
  String nonogramFinaleBestTime(String time) {
    return 'Migliore $time';
  }

  @override
  String get nonogramFinaleComingSoonTitle => 'Nuovi rompicapi in arrivo';

  @override
  String get nonogramFinaleComingSoonDesc =>
      'Altri rompicapi arriveranno con i prossimi aggiornamenti dell\'app. Aggiorna l\'app quando esce una nuova versione per continuare a giocare.';

  @override
  String get nonogramFinaleViewCollection => 'Vedi collezione';

  @override
  String get createTitle => 'Crea';

  @override
  String get createSubtitle => 'Crea livelli e condividili con gli amici';

  @override
  String get createNewLevel => 'Nuovo livello';

  @override
  String get createScanQr => 'Scansiona QR';

  @override
  String createTabMine(int count) {
    return 'Miei ($count)';
  }

  @override
  String createTabReceived(int count) {
    return 'Ricevuti ($count)';
  }

  @override
  String get createStatusDraft => 'Bozza';

  @override
  String get createStatusChecked => 'Verificato';

  @override
  String get createStatusNew => 'Nuovo';

  @override
  String get createStatusPlaying => 'In corso';

  @override
  String get createStatusSolved => 'Risolto';

  @override
  String get createNoRewardsNote =>
      'I livelli creati non danno ricompense e non contano per i progressi dei livelli.';

  @override
  String get createEmptyMine =>
      'Ancora nessun livello. Tocca Nuovo livello per disegnarne uno.';

  @override
  String get createEmptyReceived =>
      'Ancora niente. Scansiona il QR di un amico per giocare il suo livello.';

  @override
  String createDeleteTitle(String title) {
    return 'Eliminare \"$title\"?';
  }

  @override
  String get createDeleteBody =>
      'Il livello verrà eliminato da questo telefono e non potrà essere recuperato.';

  @override
  String get createDeleteAction => 'Elimina';

  @override
  String get createShareAction => 'Condividi';

  @override
  String get createEditorNewTitle => 'Nuovo livello';

  @override
  String get createShrinkHint =>
      'Al salvataggio il livello si adatta al tuo disegno.';

  @override
  String get createHideHint => 'Nascondi suggerimento';

  @override
  String get createDraftSaved => 'Bozza salvata';

  @override
  String get createSaveDraft => 'Salva bozza';

  @override
  String get createToolPen => 'Disegna';

  @override
  String get createClearAll => 'Cancella tutto';

  @override
  String get createToolMove => 'Sposta';

  @override
  String get createUndo => 'Annulla';

  @override
  String get createRedo => 'Ripeti';

  @override
  String get createCheckAction => 'Verifica';

  @override
  String get createGuideAction => 'Guida';

  @override
  String get createGuidePenTitle => 'Disegna';

  @override
  String get createGuidePenBody =>
      'Tocca o trascina per riempire le caselle. Se inizi a trascinare da una casella piena, cancelli quelle che attraversi.';

  @override
  String get createGuideMoveTitle => 'Sposta';

  @override
  String get createGuideMoveBody =>
      'Scegli la mano e trascina con un dito per spostare la tela. Con due dita si sposta sempre; avvicinale per lo zoom.';

  @override
  String get createGuideEditTitle => 'Cancella e annulla';

  @override
  String get createGuideEditBody =>
      'La gomma cancella tutto il disegno in un colpo. Annulla recupera i tratti uno alla volta, anche dopo aver cancellato tutto; Ripeti torna avanti.';

  @override
  String get createGuideNameTitle => 'Nome del livello';

  @override
  String get createGuideNameBody =>
      'Tocca il nome per scegliere o cambiare il nome del livello e il tuo.';

  @override
  String get createGuideCheckTitle => 'Verifica';

  @override
  String get createGuideCheckBody =>
      'Risolve il livello con la logica di righe e colonne. Le caselle che gli amici dovrebbero indovinare hanno un bordo giallo: fissane alcune o cambia il disegno.';

  @override
  String get createGuideSaveTitle => 'Salva e condividi';

  @override
  String get createGuideSaveBody =>
      'Salva una bozza per continuare dopo. Condividi verifica il livello, lo salva e crea un codice QR per gli amici. Al salvataggio il livello si adatta al disegno.';

  @override
  String get createCheckPassed =>
      'Risolvibile con la logica. Pronto da condividere!';

  @override
  String get createGuessCheckTitle =>
      'Qui gli amici dovrebbero tirare a indovinare';

  @override
  String get createPinCells => 'Fissa caselle';

  @override
  String get createChecking => 'Verifica del livello';

  @override
  String get createCheckingDetail =>
      'Risoluzione con la logica di righe e colonne';

  @override
  String get createEmptyCanvas => 'Disegna prima qualcosa.';

  @override
  String createIssueTooSmall(int min) {
    return 'L\'immagine deve essere larga e alta almeno $min caselle.';
  }

  @override
  String createIssueTooLarge(int max) {
    return 'L\'immagine può essere al massimo $max × $max caselle.';
  }

  @override
  String createGuessCount(int count) {
    return '$count caselle da indovinare';
  }

  @override
  String get createGuessTitle =>
      'Non ancora condivisibile: gli amici dovrebbero tirare a indovinare';

  @override
  String createGuessBody(int count) {
    return 'Le caselle bordate di giallo non si ricavano dagli indizi di righe e colonne. Fissa $count caselle per i giocatori e continua a condividere, oppure modifica l\'immagine in quel punto.';
  }

  @override
  String get createGuessLegend => 'Da indovinare';

  @override
  String get createPinLegend => 'Verrà fissata';

  @override
  String get createPinAndContinue => 'Fissa e continua';

  @override
  String get createEditPicture => 'Modifica immagine';

  @override
  String createPinLimit(int max) {
    return 'Al massimo $max caselle fisse per questo livello.';
  }

  @override
  String get createCannotPin =>
      'Anche con caselle fisse, questa immagine richiederebbe di indovinare. Prova a semplificarla.';

  @override
  String get createLeaveTitle => 'Uscire senza salvare?';

  @override
  String get createLeaveBody => 'Le modifiche non salvate andranno perse.';

  @override
  String get createLeaveAction => 'Esci';

  @override
  String get createNameTitle => 'Dai un nome al livello';

  @override
  String get createNameDescription =>
      'Gli amici vedranno questo nome scansionando il QR.';

  @override
  String get createNameLevel => 'Nome del livello';

  @override
  String get createNameLevelHint => 'es. Il mio gatto';

  @override
  String get createNameRequired => 'Obbligatorio';

  @override
  String get createNameMissing => 'Inserisci un nome per salvare';

  @override
  String get createNameAuthor => 'Il tuo nome';

  @override
  String get createNameAuthorHint => 'Facoltativo';

  @override
  String get createNameAuthorNote => 'Ricordato per la prossima volta';

  @override
  String get createShareTitle => 'Condividi livello';

  @override
  String get createShareSaved => 'Verificato e salvato nei tuoi livelli';

  @override
  String createBy(String name) {
    return 'di $name';
  }

  @override
  String get createShareHowTo =>
      'Gli amici aprono Pixel Nonogram › Crea › Scansiona QR per giocare. Possono scansionare questa schermata o un\'immagine salvata.';

  @override
  String get createSaveQrImage => 'Salva immagine QR';

  @override
  String get createQrSaved => 'Immagine QR salvata nelle foto';

  @override
  String get createQrSaveFailed =>
      'Impossibile salvare l\'immagine. Controlla l\'accesso alle foto nelle Impostazioni.';

  @override
  String get createDone => 'Fatto';

  @override
  String get createScanTitle => 'Scansiona QR livello';

  @override
  String get createScanHint =>
      'Inquadra un QR di livello. Funzionano anche i codici mostrati su un altro telefono.';

  @override
  String get createPickImage => 'Scegli immagine QR dalle foto';

  @override
  String get createFlash => 'Flash';

  @override
  String get createScanNoCode => 'Nessun QR trovato in questa immagine.';

  @override
  String get createScanNotLevel =>
      'Questo QR non è un livello di Pixel Nonogram.';

  @override
  String get createScanUpdate =>
      'Questo livello richiede una versione più recente dell\'app.';

  @override
  String get createScanBroken =>
      'Questo codice è danneggiato. Chiedi al tuo amico di condividerlo di nuovo.';

  @override
  String get createScanInvalid =>
      'Questo livello non rispetta le regole e non si può giocare.';

  @override
  String get createScanOwn => 'È uno dei tuoi livelli.';

  @override
  String get createScanNoCamera =>
      'Fotocamera non disponibile. Consenti l\'accesso alla fotocamera nelle Impostazioni o scegli un\'immagine QR dalle foto.';

  @override
  String createReceivedFrom(String name) {
    return '$name ti ha inviato un livello';
  }

  @override
  String get createReceivedAnon => 'Hai ricevuto un livello';

  @override
  String get createAlreadyReceived => 'Hai già questo livello.';

  @override
  String get createPlayNow => 'Gioca ora';

  @override
  String get createLater => 'Più tardi (salvato in Ricevuti)';

  @override
  String get createLevelGeneric => 'Livello creato';

  @override
  String createLevelBy(String name) {
    return 'Di $name';
  }

  @override
  String get createSolvedMessage =>
      'Ottimo! Hai risolto questo livello creato.';

  @override
  String get createBackToHub => 'Torna a Crea';
}
