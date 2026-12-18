// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'MHWilds Assistant';

  @override
  String get settings => 'Impostazioni';

  @override
  String get darkMode => 'Modalità scura';

  @override
  String get language => 'Lingua';

  @override
  String get systemDefault => 'Predefinito di sistema';

  @override
  String get locations => 'Luoghi';

  @override
  String get monsters => 'Mostri';

  @override
  String get weapons => 'Armi';

  @override
  String get armor => 'Armatura';

  @override
  String get items => 'Oggetti';

  @override
  String get decorations => 'Decorazioni';

  @override
  String get skills => 'Abilità';

  @override
  String get talismans => 'Talismani';

  @override
  String get reset => 'Reimposta';

  @override
  String get skillDetails => 'Dettagli abilità';

  @override
  String get monsterNotFound => 'Mostro non trovato';

  @override
  String errorWithMessage(String message) {
    return 'Errore: $message';
  }

  @override
  String get close => 'Chiudi';

  @override
  String get goToStore => 'Vai allo store';

  @override
  String get newVersionAvailable => 'Nuova versione disponibile';

  @override
  String get appearance => 'Aspetto';

  @override
  String get on => 'Attivo';

  @override
  String get offDefault => 'Disattivato (predefinito)';

  @override
  String get armorSets => 'Set di armatura';

  @override
  String get menuMonstersSubtitle => 'Database di tutti i mostri';

  @override
  String get menuLocationsSubtitle => 'Esplora le mappe e gli accampamenti';

  @override
  String get menuItemsSubtitle => 'Materiali e risorse';

  @override
  String get menuDecorationsSubtitle => 'Gemme e gioielli abilità';

  @override
  String get menuTalismansSubtitle => 'Accessori potenti';

  @override
  String get menuArmorSetsSubtitle => 'Collezioni di armature complete';

  @override
  String get menuWeaponsSubtitle => 'Armi e strumenti da combattimento';

  @override
  String get menuSkillsSubtitle => 'Abilità ed effetti di combattimento';

  @override
  String get buildOptimizer => 'Ottimizzatore build';

  @override
  String get buildOptimizerMenuSubtitle =>
      'Ottimizza la tua build e le tue abilità';

  @override
  String get buildOptimizerCreditsIntro =>
      'Questa schermata integra MH Wilds Build Optimizer come collaborazione esterna.';

  @override
  String get buildOptimizerCreditsCreator => 'Creato da Nenrikido (Nenri).';

  @override
  String get buildCrafter => 'Creatore di build';

  @override
  String get buildCrafterMenuSubtitle => 'Pianifica e crea build';

  @override
  String get buildCrafterCreditsIntro =>
      'Questa schermata integra MH Wilds Build Crafter come collaborazione esterna.';

  @override
  String get buildCrafterCreditsCreator => 'Creato da Cay.';

  @override
  String get buildCrafterWebViewUnavailable =>
      'WebView non è disponibile su questa piattaforma.';

  @override
  String get buildCrafterOpenInBrowser => 'Apri nel browser';

  @override
  String get rateAppReminder =>
      'Non dimenticare di valutare l\'app se ti piace.';

  @override
  String get understood => 'Capito';

  @override
  String get web => 'Web';

  @override
  String updateMessageWithBoth(String currentVersion, String newVersion) {
    return 'Hai la versione $currentVersion. Una nuova versione ($newVersion) è disponibile nello store. Aggiorna per le ultime migliorie e correzioni.';
  }

  @override
  String updateMessageCurrentOnly(String currentVersion) {
    return 'Hai la versione $currentVersion. Una nuova versione è disponibile nello store. Aggiorna per le ultime migliorie e correzioni.';
  }

  @override
  String updateMessageNewOnly(String newVersion) {
    return 'Una nuova versione ($newVersion) è disponibile nello store. Aggiorna per le ultime migliorie e correzioni.';
  }

  @override
  String get updateMessageGeneric =>
      'Una nuova versione è disponibile nello store. Aggiorna per le ultime migliorie e correzioni.';

  @override
  String get filters => 'Filtri';

  @override
  String get loadingSkills => 'Caricamento abilità...';

  @override
  String get searchByName => 'Cerca per nome';

  @override
  String get enterMonsterName => 'Inserisci il nome del mostro...';

  @override
  String get searchBySpecies => 'Cerca per specie';

  @override
  String get enterSpecies => 'Inserisci la specie...';

  @override
  String get loadingMonsters => 'Caricamento mostri...';

  @override
  String get noMonstersFound => 'Nessun mostro trovato';

  @override
  String get tryAdjustingFilters => 'Prova a modificare i filtri';

  @override
  String get type => 'Tipo';

  @override
  String get rarity => 'Rarità';

  @override
  String rarityLevel(int n) {
    return 'Rarità $n';
  }

  @override
  String get enterWeaponName => 'Inserisci il nome dell\'arma...';

  @override
  String get enterItemName => 'Inserisci il nome dell\'oggetto...';

  @override
  String get enterArmorSetName => 'Inserisci il nome del set armatura...';

  @override
  String get enterTalismanName => 'Inserisci il nome del talismano...';

  @override
  String get enterSkillName => 'Inserisci il nome dell\'abilità...';

  @override
  String get enterDecorationName => 'Inserisci il nome della decorazione...';

  @override
  String get loadingWeapons => 'Caricamento armi...';

  @override
  String get loadingItems => 'Caricamento oggetti...';

  @override
  String get loadingArmorSets => 'Caricamento set armatura...';

  @override
  String get loadingTalismans => 'Caricamento talismani...';

  @override
  String get loadingDecorations => 'Caricamento decorazioni...';

  @override
  String get noWeaponsFound => 'Nessuna arma trovata';

  @override
  String get noItemsFound => 'Nessun oggetto trovato';

  @override
  String get noArmorSetsFound => 'Nessun set armatura trovato';

  @override
  String get noTalismansFound => 'Nessun talismano trovato';

  @override
  String get noSkillsFound => 'Nessuna abilità trovata';

  @override
  String get noDecorationsFound => 'Nessuna decorazione trovata';

  @override
  String get armorSlotHead => 'Head';

  @override
  String get armorSlotChest => 'Chest';

  @override
  String get armorSlotArms => 'Arms';

  @override
  String get armorSlotWaist => 'Waist';

  @override
  String get armorSlotLegs => 'Legs';

  @override
  String get typeWeapon => 'Weapon';

  @override
  String get typeArmor => 'Armor';

  @override
  String get typeGroup => 'Group';

  @override
  String get typeSet => 'Set';

  @override
  String get weaponKindGreatSword => 'Spadone';

  @override
  String get weaponKindLongSword => 'Spada lunga';

  @override
  String get weaponKindSwordShield => 'Spada e scudo';

  @override
  String get weaponKindDualBlades => 'Doppie lame';

  @override
  String get weaponKindHammer => 'Martello';

  @override
  String get weaponKindHuntingHorn => 'Corno da caccia';

  @override
  String get weaponKindLance => 'Lancia';

  @override
  String get weaponKindGunlance => 'Lancia-fucile';

  @override
  String get weaponKindSwitchAxe => 'Spadascia';

  @override
  String get weaponKindChargeBlade => 'Lama caricata';

  @override
  String get weaponKindInsectGlaive => 'Falcione insetto';

  @override
  String get weaponKindBow => 'Arco';

  @override
  String get weaponKindLightBowgun => 'Balestra leggera';

  @override
  String get weaponKindHeavyBowgun => 'Balestra pesante';

  @override
  String get pieces => 'pezzi';

  @override
  String get defense => 'Difesa';

  @override
  String get baseDefense => 'Difesa base';

  @override
  String get slots => 'Slot';

  @override
  String get resistances => 'Resistenze';

  @override
  String get noSlots => 'Nessuno slot';

  @override
  String get noResistances => 'Nessuna resistenza';

  @override
  String get physicalDamage => 'Danno fisico';

  @override
  String get affinity => 'Affinità';

  @override
  String get sharpness => 'Nitidezza';

  @override
  String get element => 'Elemento';

  @override
  String get statusEffect => 'Effetto di stato';

  @override
  String get phial => 'Fiala';

  @override
  String get coatings => 'Rivestimenti';

  @override
  String get shell => 'Guscio';

  @override
  String get melody => 'Melodia';

  @override
  String get songs => 'canzoni';

  @override
  String get echoBubble => 'Bolla d\'eco';

  @override
  String get echoWave => 'Onda d\'eco';

  @override
  String get ammo => 'Munizioni';

  @override
  String get kinsect => 'Insetto';

  @override
  String get level => 'Livello';

  @override
  String campsOfLevel(int n) {
    return 'Accampamenti di Livello $n';
  }

  @override
  String get risk => 'Rischio';

  @override
  String get zone => 'Zona';

  @override
  String get zones => 'Zone';

  @override
  String get loadingMap => 'Caricamento mappa...';

  @override
  String get noMapImagesFound => 'Nessuna immagine della mappa trovata';

  @override
  String get monsterInformation => 'Informazioni sul Mostro';

  @override
  String get species => 'Specie';

  @override
  String get description => 'Descrizione';

  @override
  String get features => 'Caratteristiche';

  @override
  String get huntingTips => 'Consigli di Caccia';

  @override
  String get monsterVariants => 'Varianti del Mostro';

  @override
  String get statistics => 'Statistiche';

  @override
  String get baseHealth => 'Salute Base';

  @override
  String get sizeRange => 'Intervallo di Dimensione';

  @override
  String get elements => 'Elementi';

  @override
  String get weaknessesAndResistances => 'Debolezze e Resistenze';

  @override
  String get weaknesses => 'Debolezze';

  @override
  String get noKnownWeaknesses => 'Nessuna debolezza nota';

  @override
  String get noKnownResistances => 'Nessuna resistenza nota';

  @override
  String get highRank => 'Rango Alto';

  @override
  String get lowRank => 'Rango Basso';

  @override
  String get crownSizes => 'Dimensioni della Corona';

  @override
  String get baseSize => 'Dimensione base';

  @override
  String get miniCrown => 'Corona mini';

  @override
  String get silverCrown => 'Corona d\'argento';

  @override
  String get goldCrown => 'Corona d\'oro';

  @override
  String get elementsAndAilments => 'Elementi e Afflizioni';

  @override
  String get monstersThatDropThisItem =>
      'Mostri che lasciano cadere questo oggetto:';

  @override
  String get dropConditions => 'Condizioni di caduta:';

  @override
  String get craftingRecipe => 'Ricetta di Creazione:';

  @override
  String get requiredMaterials => 'Materiali Richiesti:';

  @override
  String get skillRanks => 'Ranghi di Abilità:';

  @override
  String get rank => 'Rango';

  @override
  String get monsterType => 'Tipo';

  @override
  String get monsterTypeLarge => 'Mostri grandi';

  @override
  String get monsterTypeSmall => 'Mostri piccoli';

  @override
  String get errorLoadingSkills => 'Errore nel caricamento delle abilità';

  @override
  String get noSkillsAvailable => 'Nessuna abilità disponibile';

  @override
  String get craftingMaterials => 'Materiali di Creazione';

  @override
  String get craft => 'Crea';

  @override
  String get upgrade => 'Migliora';

  @override
  String get defenseBonus => 'Bonus Difesa';

  @override
  String get elderseal => 'Sigillo Antico';

  @override
  String get lv => 'Liv';

  @override
  String get sharpnessRed => 'Rosso';

  @override
  String get sharpnessOrange => 'Arancione';

  @override
  String get sharpnessYellow => 'Giallo';

  @override
  String get sharpnessGreen => 'Verde';

  @override
  String get sharpnessBlue => 'Blu';

  @override
  String get sharpnessWhite => 'Bianco';

  @override
  String get sharpnessPurple => 'Viola';

  @override
  String get setBonus => 'Bonus Set:';

  @override
  String get locationsLabel => 'Posizioni:';

  @override
  String get breakableParts => 'Parti Rompibili';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get unknownMap => 'Mappa Sconosciuta';

  @override
  String get map => 'Mappa';

  @override
  String get rateAppTitle => 'Enjoying the app?';

  @override
  String get rateAppMessage =>
      'Are you enjoying MHWilds Assistant? Your review helps us keep improving.';

  @override
  String get rateAppYes => 'Yes, I love it!';

  @override
  String get rateAppNo => 'Not now / No';

  @override
  String get rateAppAction => 'Rate application';

  @override
  String get speciesFangedWyvern => 'Wyvern zannuto';

  @override
  String get speciesFlyingWyvern => 'Wyvern volante';

  @override
  String get speciesBruteWyvern => 'Wyvern bruto';

  @override
  String get speciesBirdWyvern => 'Wyvern rapace';

  @override
  String get speciesPiscineWyvern => 'Wyvern ittico';

  @override
  String get speciesFangedBeast => 'Bestia zannuta';

  @override
  String get speciesElderDragon => 'Drago anziano';

  @override
  String get speciesRelicat => 'Relicat';

  @override
  String get speciesNeopteron => 'Neopteron';

  @override
  String get speciesTemnoceran => 'Temnoceran';

  @override
  String get speciesLeviathan => 'Leviathan';

  @override
  String get speciesAmphibian => 'Anfibio';

  @override
  String get speciesSnakeWyvern => 'Wyvern serpente';

  @override
  String get monsterKindLarge => 'Mostro grande';

  @override
  String get monsterKindSmall => 'Mostro piccolo';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get camps => 'Accampamenti';

  @override
  String get openOptimizer => 'Apri ottimizzatore';

  @override
  String get ok => 'OK';

  @override
  String get webViewNotSupported =>
      'WebView non è disponibile su questa piattaforma.';

  @override
  String get openInBrowserHint =>
      'Puoi aprire l\'ottimizzatore nel tuo browser.';

  @override
  String get weaponTree => 'Weapon Tree';

  @override
  String get previousWeapon => 'Upgrades from';

  @override
  String get upgradesTo => 'Upgrades to';

  @override
  String get listView => 'Lista';

  @override
  String get treeView => 'Albero';

  @override
  String get treeSeries => 'Serie dell\'albero';

  @override
  String get enterSeriesName => 'Inserisci il nome della serie...';

  @override
  String get noSeries => 'Nessuna serie';

  @override
  String get treeViewTooltip => 'Vista ad albero';

  @override
  String get tableViewTooltip => 'Vista tabella';

  @override
  String get errorLoadingWeaponDetails =>
      'Errore durante il caricamento dei dettagli dell\'arma';

  @override
  String get masterRank => 'Rango Maestro';

  @override
  String get retry => 'Riprova';

  @override
  String get errorOffline =>
      'Nessuna connessione. Controlla internet e riprova.';

  @override
  String get errorLoadingData => 'Impossibile caricare i dati. Riprova.';

  @override
  String offlineDataFrom(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.Md(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Offline · dati del $dateString';
  }

  @override
  String get creditsTooltip => 'Crediti';

  @override
  String get elementFire => 'Fuoco';

  @override
  String get elementWater => 'Acqua';

  @override
  String get elementIce => 'Ghiaccio';

  @override
  String get elementThunder => 'Fulmine';

  @override
  String get elementDragon => 'Drago';

  @override
  String get elementParalysis => 'Paralisi';

  @override
  String get elementPoison => 'Veleno';

  @override
  String get elementSleep => 'Sonno';

  @override
  String get elementBlastblight => 'Esplosione';

  @override
  String get elementBlast => 'Esplosivo';

  @override
  String get elementFireblight => 'Piaga del fuoco';

  @override
  String get elementWaterblight => 'Piaga dell\'acqua';

  @override
  String get elementIceblight => 'Piaga del ghiaccio';

  @override
  String get elementThunderblight => 'Piaga del fulmine';

  @override
  String get elementDragonblight => 'Piaga del drago';

  @override
  String get elementFrostblight => 'Congelamento';

  @override
  String get elementWebbed => 'Imbrigliato';

  @override
  String get elementBleeding => 'Sanguinamento';

  @override
  String get elementFrenzy => 'Frenesia';

  @override
  String get ailmentDescThunderblight =>
      'La Piaga del fulmine è causata dall\'elemento Fulmine e aumenta la probabilità che gli attacchi dei mostri stordiscano il cacciatore.\nSi cura consumando una Nulberry o usando un Cleanser Booster.';

  @override
  String get ailmentDescWaterblight =>
      'La Piaga dell\'acqua è causata dall\'elemento Acqua e riduce il recupero della resistenza del cacciatore.\nSi cura consumando una Nulberry o usando un Cleanser Booster.';

  @override
  String get ailmentDescFireblight =>
      'La Piaga del fuoco è causata dall\'elemento Fuoco e fa perdere salute al cacciatore nel tempo.\nSi cura consumando una Nulberry. Se c\'è acqua vicino, ci si può tuffare dentro o rotolare 3 volte a terra.';

  @override
  String get ailmentDescIceblight =>
      'La Piaga del ghiaccio è causata dall\'elemento Ghiaccio e aumenta il consumo di resistenza quando si corre, si attacca o si schiva.\nSi cura consumando una Nulberry.';

  @override
  String get ailmentDescDragonblight =>
      'La Piaga del drago è causata dall\'elemento Drago e annulla gli effetti dannosi e l\'accumulo di stati di questo elemento.\nSi cura consumando una Nulberry.';

  @override
  String get ailmentDescBlast =>
      'Esplosivo è uno stato che marca un mostro e permette di danneggiarlo con piccole esplosioni.\nSi cura con una Nulberry o schivando con una rotolata fino a tre volte.';

  @override
  String get ailmentDescBlastblight =>
      'L\'Esplosione fa esplodere il bersaglio dopo un po\' di tempo o quando subisce un attacco potente.\nSi cura con una Nulberry o schivando con una rotolata fino a tre volte.';

  @override
  String get ailmentDescBleeding =>
      'Il Sanguinamento fa perdere salute al cacciatore quando si muove, attacca o schiva.\nSi cura mangiando un Astera Jerky, una Well-Done Steak o una Sushifish Scale, oppure accucciandosi per alcuni secondi.';

  @override
  String get ailmentDescFrenzy =>
      'La Frenesia fa subire temporaneamente più danni al cacciatore quando è completamente infetto.\nSi cura usando una Nulberry.';

  @override
  String get ailmentDescFrostblight =>
      'Il Congelamento impedisce temporaneamente al cacciatore di muoversi o agire.\nSi cura con un Cleanser o con Resistenza all\'immobilizzazione di livello 3.';

  @override
  String get ailmentDescWebbed =>
      'Imbrigliato impedisce temporaneamente al cacciatore di muoversi o agire.\nSi cura con un Cleanser, muovendosi, premendo i pulsanti, venendo colpiti da un attacco o subendo un colpo.';

  @override
  String get ailmentDescPoison =>
      'Il Veleno riduce gradualmente la salute del bersaglio nel tempo.\nSi cura con Antidote, Herbal Medicine o Herbal Powder.';

  @override
  String get ailmentDescSleep =>
      'Il Sonno fa addormentare il bersaglio, che diventa vulnerabile a un singolo attacco.\nIl bersaglio si sveglia quando subisce danni.\nSi cura con un Energy Drink, usato da un alleato o da un mostro.';

  @override
  String get ailmentDescParalysis =>
      'La Paralisi immobilizza il cacciatore o il mostro e lo rende vulnerabile a danni maggiori finché dura.\nSi cura con impatti dal forte contraccolpo, come un colpo verso l\'alto di un Martello o uno Spadone.';

  @override
  String get announcements => 'Annunci';

  @override
  String get announcementsNew => 'Annunci (nuovo)';

  @override
  String get loadingAnnouncements => 'Caricamento annunci...';

  @override
  String get noAnnouncements => 'Ancora nessun annuncio';

  @override
  String get openLink => 'Apri link';

  @override
  String get reportBug => 'Segnala un bug';

  @override
  String get bugReportDescriptionLabel => 'Cosa è successo?';

  @override
  String get bugReportDescriptionHint =>
      'Descrivi il problema e come riprodurlo';

  @override
  String get bugReportDescriptionRequired => 'Descrivi il problema';

  @override
  String get bugReportContactLabel => 'La tua email (facoltativa)';

  @override
  String get bugReportContactHint => 'Solo se vuoi ricevere una risposta';

  @override
  String get bugReportAttach => 'Allega immagini o video';

  @override
  String bugReportAttachLimit(int max, int mb) {
    return 'Fino a $max file, $mb MB in totale';
  }

  @override
  String get bugReportRemoveAttachment => 'Rimuovi allegato';

  @override
  String get bugReportSend => 'Invia segnalazione';

  @override
  String get bugReportSending => 'Invio...';

  @override
  String get bugReportSent => 'Grazie! La tua segnalazione è stata inviata.';

  @override
  String get bugReportFailed =>
      'Impossibile inviare la segnalazione. Riprova più tardi.';

  @override
  String bugReportTooMany(int max) {
    return 'Puoi allegare al massimo $max file.';
  }

  @override
  String bugReportTooLarge(int mb) {
    return 'Gli allegati superano $mb MB.';
  }

  @override
  String get bugReportPrivacy =>
      'La segnalazione include versione dell\'app, piattaforma e lingua.';

  @override
  String get rewardTargetReward => 'Ricompensa bersaglio';

  @override
  String get rewardCarve => 'Squartamento';

  @override
  String get rewardBrokenPart => 'Parte rotta';

  @override
  String get rewardCarveRotten => 'Squartamento (marcio)';

  @override
  String get rewardWoundDestroyed => 'Ferita distrutta';

  @override
  String get rewardTemperedWoundDestroyed => 'Ferita distrutta (temprato)';

  @override
  String get rewardCarveSevered => 'Squartamento (parte recisa)';

  @override
  String get rewardCarveRottenSevered => 'Squartamento (marcio, parte recisa)';

  @override
  String get rewardCarveCrystallized => 'Squartamento (cristallizzato)';

  @override
  String get rewardBrokenFragment => 'Frammento rotto';

  @override
  String get maps => 'Mappe';

  @override
  String get missions => 'Missioni';

  @override
  String get loadingMissions => 'Caricamento missioni...';

  @override
  String get noMissionsFound => 'Nessuna missione trovata';

  @override
  String get missionKindMain => 'Storia principale';

  @override
  String get missionKindSide => 'Storia secondaria';

  @override
  String get missionKindExtra => 'Extra';

  @override
  String get missionKindOptional => 'Missioni facoltative';

  @override
  String get missionKindAssignment => 'Incarichi';

  @override
  String get objectiveKindHunt => 'Cacciare';

  @override
  String get objectiveKindKill => 'Abbattere';

  @override
  String get objectiveKindCapture => 'Catturare';

  @override
  String get objectiveKindCollect => 'Raccogliere';

  @override
  String get objectiveKindTransport => 'Trasportare';

  @override
  String get objectiveKindArena => 'Arena';

  @override
  String get objectiveKindBossRush => 'Boss rush';

  @override
  String get objectiveKindRepel => 'Respingere';

  @override
  String get missionObjective => 'Obiettivo';

  @override
  String get missionLocation => 'Luogo';

  @override
  String get missionTargets => 'Bersagli';

  @override
  String get missionTasks => 'Fasi';

  @override
  String get missionClient => 'Committente';

  @override
  String get missionLevel => 'Livello missione';

  @override
  String get missionTimeLimit => 'Limite di tempo';

  @override
  String missionMinutes(int n) {
    return '$n min';
  }

  @override
  String get missionLives => 'Vite';

  @override
  String get missionHunterRank => 'Grado cacciatore';

  @override
  String get missionMaxPlayers => 'Giocatori max.';

  @override
  String get missionRewards => 'Ricompense';

  @override
  String get missionZenny => 'Zenny';

  @override
  String get missionHrPoints => 'Punti GC';

  @override
  String get missionGuildPoints => 'Punti gilda';

  @override
  String missionChapter(int n) {
    return 'Capitolo $n';
  }

  @override
  String get missionDropChance => 'Probabilità';

  @override
  String get missionKindAll => 'Tutte';
}
