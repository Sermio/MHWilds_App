// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'MHWilds Assistant';

  @override
  String get settings => 'Einstellungen';

  @override
  String get darkMode => 'Dunkelmodus';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get locations => 'Orte';

  @override
  String get monsters => 'Monster';

  @override
  String get weapons => 'Waffen';

  @override
  String get armor => 'Rüstung';

  @override
  String get items => 'Gegenstände';

  @override
  String get decorations => 'Dekorationen';

  @override
  String get skills => 'Fertigkeiten';

  @override
  String get talismans => 'Talismane';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get skillDetails => 'Fähigkeitsdetails';

  @override
  String get monsterNotFound => 'Monster nicht gefunden';

  @override
  String errorWithMessage(String message) {
    return 'Fehler: $message';
  }

  @override
  String get close => 'Schließen';

  @override
  String get goToStore => 'Zum Store';

  @override
  String get newVersionAvailable => 'Neue Version verfügbar';

  @override
  String get appearance => 'Darstellung';

  @override
  String get on => 'An';

  @override
  String get offDefault => 'Aus (Standard)';

  @override
  String get armorSets => 'Rüstungssets';

  @override
  String get menuMonstersSubtitle => 'Datenbank aller Monster';

  @override
  String get menuLocationsSubtitle => 'Entdecke Karten und Lager';

  @override
  String get menuItemsSubtitle => 'Materialien und Ressourcen';

  @override
  String get menuDecorationsSubtitle => 'Fähigkeits-Edelsteine und Juwelen';

  @override
  String get menuTalismansSubtitle => 'Mächtige Accessoires';

  @override
  String get menuArmorSetsSubtitle => 'Vollständige Rüstungssammlungen';

  @override
  String get menuWeaponsSubtitle => 'Kampfwaffen und -werkzeuge';

  @override
  String get menuSkillsSubtitle => 'Kampffähigkeiten und -effekte';

  @override
  String get buildOptimizer => 'Build-Optimierer';

  @override
  String get buildOptimizerMenuSubtitle =>
      'Optimiere dein Build und deine Fähigkeiten';

  @override
  String get buildOptimizerCreditsIntro =>
      'Dieser Bildschirm integriert den MH Wilds Build Optimizer als externe Zusammenarbeit.';

  @override
  String get buildOptimizerCreditsCreator => 'Erstellt von Nenrikido (Nenri).';

  @override
  String get buildCrafter => 'Build-Crafter';

  @override
  String get buildCrafterMenuSubtitle => 'Plane und erstelle Builds';

  @override
  String get buildCrafterCreditsIntro =>
      'Dieser Bildschirm integriert MH Wilds Build Crafter als externe Zusammenarbeit.';

  @override
  String get buildCrafterCreditsCreator => 'Erstellt von Cay.';

  @override
  String get buildCrafterWebViewUnavailable =>
      'WebView ist auf dieser Plattform nicht verfügbar.';

  @override
  String get buildCrafterOpenInBrowser => 'Im Browser öffnen';

  @override
  String get rateAppReminder =>
      'Vergiss nicht, die App zu bewerten, wenn sie dir gefällt.';

  @override
  String get understood => 'Verstanden';

  @override
  String get web => 'Web';

  @override
  String updateMessageWithBoth(String currentVersion, String newVersion) {
    return 'Sie haben Version $currentVersion. Eine neue Version ($newVersion) ist im Store verfügbar. Aktualisieren Sie für die neuesten Verbesserungen und Korrekturen.';
  }

  @override
  String updateMessageCurrentOnly(String currentVersion) {
    return 'Sie haben Version $currentVersion. Eine neue Version ist im Store verfügbar. Aktualisieren Sie für die neuesten Verbesserungen und Korrekturen.';
  }

  @override
  String updateMessageNewOnly(String newVersion) {
    return 'Eine neue Version ($newVersion) ist im Store verfügbar. Aktualisieren Sie für die neuesten Verbesserungen und Korrekturen.';
  }

  @override
  String get updateMessageGeneric =>
      'Eine neue Version ist im Store verfügbar. Aktualisieren Sie für die neuesten Verbesserungen und Korrekturen.';

  @override
  String get filters => 'Filter';

  @override
  String get loadingSkills => 'Fertigkeiten werden geladen...';

  @override
  String get searchByName => 'Nach Name suchen';

  @override
  String get enterMonsterName => 'Monstername eingeben...';

  @override
  String get searchBySpecies => 'Nach Art suchen';

  @override
  String get enterSpecies => 'Art eingeben...';

  @override
  String get loadingMonsters => 'Monster werden geladen...';

  @override
  String get noMonstersFound => 'Keine Monster gefunden';

  @override
  String get tryAdjustingFilters => 'Filter anpassen';

  @override
  String get type => 'Typ';

  @override
  String get rarity => 'Seltenheit';

  @override
  String rarityLevel(int n) {
    return 'Seltenheit $n';
  }

  @override
  String get enterWeaponName => 'Waffenname eingeben...';

  @override
  String get enterItemName => 'Gegenstandsname eingeben...';

  @override
  String get enterArmorSetName => 'Rüstungsset-Name eingeben...';

  @override
  String get enterTalismanName => 'Talisman-Name eingeben...';

  @override
  String get enterSkillName => 'Fähigkeitsname eingeben...';

  @override
  String get enterDecorationName => 'Dekorationsname eingeben...';

  @override
  String get loadingWeapons => 'Waffen werden geladen...';

  @override
  String get loadingItems => 'Gegenstände werden geladen...';

  @override
  String get loadingArmorSets => 'Rüstungssets werden geladen...';

  @override
  String get loadingTalismans => 'Talismane werden geladen...';

  @override
  String get loadingDecorations => 'Dekorationen werden geladen...';

  @override
  String get noWeaponsFound => 'Keine Waffen gefunden';

  @override
  String get noItemsFound => 'Keine Gegenstände gefunden';

  @override
  String get noArmorSetsFound => 'Keine Rüstungssets gefunden';

  @override
  String get noTalismansFound => 'Keine Talismane gefunden';

  @override
  String get noSkillsFound => 'Keine Fertigkeiten gefunden';

  @override
  String get noDecorationsFound => 'Keine Dekorationen gefunden';

  @override
  String get armorSlotHead => 'Kopf';

  @override
  String get armorSlotChest => 'Brust';

  @override
  String get armorSlotArms => 'Arme';

  @override
  String get armorSlotWaist => 'Taille';

  @override
  String get armorSlotLegs => 'Beine';

  @override
  String get typeWeapon => 'Waffe';

  @override
  String get typeArmor => 'Rüstung';

  @override
  String get typeGroup => 'Gruppe';

  @override
  String get typeSet => 'Set';

  @override
  String get weaponKindGreatSword => 'Großschwert';

  @override
  String get weaponKindLongSword => 'Langschwert';

  @override
  String get weaponKindSwordShield => 'Schwert & Schild';

  @override
  String get weaponKindDualBlades => 'Doppelklingen';

  @override
  String get weaponKindHammer => 'Hammer';

  @override
  String get weaponKindHuntingHorn => 'Jagdhorn';

  @override
  String get weaponKindLance => 'Lanze';

  @override
  String get weaponKindGunlance => 'Gewehrlanze';

  @override
  String get weaponKindSwitchAxe => 'Morph-Axt';

  @override
  String get weaponKindChargeBlade => 'Energieklinge';

  @override
  String get weaponKindInsectGlaive => 'Insektenglefe';

  @override
  String get weaponKindBow => 'Bogen';

  @override
  String get weaponKindLightBowgun => 'Leichtes Bogengewehr';

  @override
  String get weaponKindHeavyBowgun => 'Schweres Bogengewehr';

  @override
  String get pieces => 'Teile';

  @override
  String get defense => 'Verteidigung';

  @override
  String get baseDefense => 'Grundverteidigung';

  @override
  String get slots => 'Steckplätze';

  @override
  String get resistances => 'Resistenzen';

  @override
  String get noSlots => 'Keine Steckplätze';

  @override
  String get noResistances => 'Keine Resistenzen';

  @override
  String get physicalDamage => 'Physischer Schaden';

  @override
  String get affinity => 'Affinität';

  @override
  String get sharpness => 'Schärfe';

  @override
  String get element => 'Element';

  @override
  String get statusEffect => 'Status-Effekt';

  @override
  String get phial => 'Phiole';

  @override
  String get coatings => 'Beschichtungen';

  @override
  String get shell => 'Hülse';

  @override
  String get melody => 'Melodie';

  @override
  String get songs => 'Lieder';

  @override
  String get echoBubble => 'Echo-Blase';

  @override
  String get echoWave => 'Echo-Welle';

  @override
  String get ammo => 'Munition';

  @override
  String get kinsect => 'Insekt';

  @override
  String get level => 'Stufe';

  @override
  String campsOfLevel(int n) {
    return 'Lager der Stufe $n';
  }

  @override
  String get risk => 'Risiko';

  @override
  String get zone => 'Zone';

  @override
  String get zones => 'Zonen';

  @override
  String get loadingMap => 'Karte wird geladen...';

  @override
  String get noMapImagesFound => 'Keine Kartenbilder gefunden';

  @override
  String get monsterInformation => 'Monster-Informationen';

  @override
  String get species => 'Art';

  @override
  String get description => 'Beschreibung';

  @override
  String get features => 'Eigenschaften';

  @override
  String get huntingTips => 'Jagdtipps';

  @override
  String get monsterVariants => 'Monster-Varianten';

  @override
  String get statistics => 'Statistiken';

  @override
  String get baseHealth => 'Basis-Gesundheit';

  @override
  String get sizeRange => 'Größenbereich';

  @override
  String get elements => 'Elemente';

  @override
  String get weaknessesAndResistances => 'Schwächen und Widerstände';

  @override
  String get weaknesses => 'Schwächen';

  @override
  String get noKnownWeaknesses => 'Keine bekannten Schwächen';

  @override
  String get noKnownResistances => 'Keine bekannten Widerstände';

  @override
  String get highRank => 'Hoher Rang';

  @override
  String get lowRank => 'Niedriger Rang';

  @override
  String get crownSizes => 'Kronengrößen';

  @override
  String get baseSize => 'Basisgröße';

  @override
  String get miniCrown => 'Mini-Krone';

  @override
  String get silverCrown => 'Silberne Krone';

  @override
  String get goldCrown => 'Goldene Krone';

  @override
  String get elementsAndAilments => 'Elemente und Leiden';

  @override
  String get monstersThatDropThisItem =>
      'Monster, die diesen Gegenstand fallen lassen:';

  @override
  String get dropConditions => 'Bedingungen:';

  @override
  String get craftingRecipe => 'Herstellungsrezept:';

  @override
  String get requiredMaterials => 'Benötigte Materialien:';

  @override
  String get skillRanks => 'Fähigkeitsränge:';

  @override
  String get rank => 'Rang';

  @override
  String get monsterType => 'Typ';

  @override
  String get monsterTypeLarge => 'Große Monster';

  @override
  String get monsterTypeSmall => 'Kleine Monster';

  @override
  String get errorLoadingSkills => 'Fehler beim Laden der Fähigkeiten';

  @override
  String get noSkillsAvailable => 'Keine Fähigkeiten verfügbar';

  @override
  String get craftingMaterials => 'Herstellungsmaterialien';

  @override
  String get craft => 'Herstellen';

  @override
  String get upgrade => 'Verbessern';

  @override
  String get defenseBonus => 'Verteidigungsbonus';

  @override
  String get elderseal => 'Ältestensiegel';

  @override
  String get lv => 'St.';

  @override
  String get sharpnessRed => 'Rot';

  @override
  String get sharpnessOrange => 'Orange';

  @override
  String get sharpnessYellow => 'Gelb';

  @override
  String get sharpnessGreen => 'Grün';

  @override
  String get sharpnessBlue => 'Blau';

  @override
  String get sharpnessWhite => 'Weiß';

  @override
  String get sharpnessPurple => 'Lila';

  @override
  String get setBonus => 'Set-Bonus:';

  @override
  String get locationsLabel => 'Standorte:';

  @override
  String get breakableParts => 'Zerbrechbare Teile';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get unknownMap => 'Unbekannte Karte';

  @override
  String get map => 'Karte';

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
  String get speciesFangedWyvern => 'Reißzahn-Wyvern';

  @override
  String get speciesFlyingWyvern => 'Flug-Wyvern';

  @override
  String get speciesBruteWyvern => 'Brute-Wyvern';

  @override
  String get speciesBirdWyvern => 'Vogel-Wyvern';

  @override
  String get speciesPiscineWyvern => 'Fisch-Wyvern';

  @override
  String get speciesFangedBeast => 'Reißzahn-Bestie';

  @override
  String get speciesElderDragon => 'Drachenältester';

  @override
  String get speciesRelicat => 'Relicat';

  @override
  String get speciesNeopteron => 'Neopteron';

  @override
  String get speciesTemnoceran => 'Temnoceran';

  @override
  String get speciesLeviathan => 'Leviathan';

  @override
  String get speciesAmphibian => 'Amphibie';

  @override
  String get speciesSnakeWyvern => 'Schlangen-Wyvern';

  @override
  String get monsterKindLarge => 'Großes Monster';

  @override
  String get monsterKindSmall => 'Kleines Monster';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get camps => 'Lager';

  @override
  String get openOptimizer => 'Optimierer öffnen';

  @override
  String get ok => 'OK';

  @override
  String get webViewNotSupported =>
      'WebView ist auf dieser Plattform nicht verfügbar.';

  @override
  String get openInBrowserHint =>
      'Sie können den Optimierer in Ihrem Browser öffnen.';

  @override
  String get weaponTree => 'Weapon Tree';

  @override
  String get previousWeapon => 'Upgrades from';

  @override
  String get upgradesTo => 'Upgrades to';

  @override
  String get listView => 'Liste';

  @override
  String get treeView => 'Baum';

  @override
  String get treeSeries => 'Baumserie';

  @override
  String get enterSeriesName => 'Seriennamen eingeben...';

  @override
  String get noSeries => 'Keine Serie';

  @override
  String get treeViewTooltip => 'Baumansicht';

  @override
  String get tableViewTooltip => 'Tabellenansicht';

  @override
  String get errorLoadingWeaponDetails => 'Fehler beim Laden der Waffendetails';

  @override
  String get masterRank => 'Meisterrang';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get errorOffline =>
      'Keine Verbindung. Prüfe dein Internet und versuche es erneut.';

  @override
  String get errorLoadingData =>
      'Die Daten konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String offlineDataFrom(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.Md(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Offline · Daten vom $dateString';
  }

  @override
  String get creditsTooltip => 'Mitwirkende';

  @override
  String get elementFire => 'Feuer';

  @override
  String get elementWater => 'Wasser';

  @override
  String get elementIce => 'Eis';

  @override
  String get elementThunder => 'Blitz';

  @override
  String get elementDragon => 'Drache';

  @override
  String get elementParalysis => 'Lähmung';

  @override
  String get elementPoison => 'Gift';

  @override
  String get elementSleep => 'Schlaf';

  @override
  String get elementBlastblight => 'Explosion';

  @override
  String get elementBlast => 'Explosiv';

  @override
  String get elementFireblight => 'Feuerplage';

  @override
  String get elementWaterblight => 'Wasserplage';

  @override
  String get elementIceblight => 'Eisplage';

  @override
  String get elementThunderblight => 'Blitzplage';

  @override
  String get elementDragonblight => 'Drachenplage';

  @override
  String get elementFrostblight => 'Erfrierung';

  @override
  String get elementWebbed => 'Verstrickt';

  @override
  String get elementBleeding => 'Blutung';

  @override
  String get elementFrenzy => 'Raserei';

  @override
  String get ailmentDescThunderblight =>
      'Blitzplage wird durch das Element Blitz verursacht und erhöht die Chance, dass Monsterangriffe den Jäger betäuben.\nSie wird durch den Verzehr einer Nulberry oder die Verwendung eines Cleanser Booster geheilt.';

  @override
  String get ailmentDescWaterblight =>
      'Wasserplage wird durch das Element Wasser verursacht und verringert die Ausdauerregeneration des Jägers.\nSie wird durch den Verzehr einer Nulberry oder die Verwendung eines Cleanser Booster geheilt.';

  @override
  String get ailmentDescFireblight =>
      'Feuerplage wird durch das Element Feuer verursacht und lässt den Jäger mit der Zeit Gesundheit verlieren.\nSie wird durch den Verzehr einer Nulberry geheilt. Ist Wasser in der Nähe, kann man hineinspringen oder sich 3-mal am Boden abrollen.';

  @override
  String get ailmentDescIceblight =>
      'Eisplage wird durch das Element Eis verursacht und erhöht den Ausdauerverbrauch beim Sprinten, Angreifen und Ausweichen.\nSie wird durch den Verzehr einer Nulberry geheilt.';

  @override
  String get ailmentDescDragonblight =>
      'Drachenplage wird durch das Element Drache verursacht und hebt die Schadenswirkung und den Statusaufbau dieses Elements auf.\nSie wird durch den Verzehr einer Nulberry geheilt.';

  @override
  String get ailmentDescBlast =>
      'Explosiv ist ein Zustand, der ein Monster markiert und ihm durch kleine Explosionen Schaden zufügen kann.\nEr wird mit einer Nulberry oder durch bis zu dreimaliges Ausweichrollen geheilt.';

  @override
  String get ailmentDescBlastblight =>
      'Explosion lässt das Ziel nach einiger Zeit oder bei einem wuchtigen Treffer explodieren.\nSie wird mit einer Nulberry oder durch bis zu dreimaliges Ausweichrollen geheilt.';

  @override
  String get ailmentDescBleeding =>
      'Blutung lässt den Jäger beim Bewegen, Angreifen oder Ausweichen Gesundheit verlieren.\nSie wird durch den Verzehr von Astera Jerky, Well-Done Steak oder Sushifish Scale oder durch einige Sekunden Ducken geheilt.';

  @override
  String get ailmentDescFrenzy =>
      'Raserei lässt den Jäger vorübergehend mehr Schaden erleiden, wenn er vollständig infiziert ist.\nSie wird mit einer Nulberry geheilt.';

  @override
  String get ailmentDescFrostblight =>
      'Erfrierung hindert den Jäger vorübergehend daran, sich zu bewegen oder zu handeln.\nSie wird mit einem Cleanser oder mit Fesselresistenz Stufe 3 geheilt.';

  @override
  String get ailmentDescWebbed =>
      'Verstrickt hindert den Jäger vorübergehend daran, sich zu bewegen oder zu handeln.\nEs wird mit einem Cleanser, durch Bewegen, Tastendrücke, einen Angriff, der ihn wegschleudert, oder einen Treffer gelöst.';

  @override
  String get ailmentDescPoison =>
      'Gift verringert mit der Zeit allmählich die Gesundheit des Ziels.\nEs wird mit Antidote, Herbal Medicine oder Herbal Powder geheilt.';

  @override
  String get ailmentDescSleep =>
      'Schlaf lässt das Ziel einschlafen und macht es für einen einmaligen Angriff verwundbar.\nDas Ziel wacht auf, sobald es Schaden erhält.\nEr wird mit einem Energy Drink geheilt, von einem Verbündeten oder einem Monster.';

  @override
  String get ailmentDescParalysis =>
      'Lähmung macht den Jäger oder das Monster bewegungsunfähig und anfälliger für erhöhten Schaden, solange sie anhält.\nSie wird durch Treffer mit starkem Rückstoß geheilt, etwa einen Aufwärtshieb mit Hammer oder Großschwert.';

  @override
  String get announcements => 'Ankündigungen';

  @override
  String get announcementsNew => 'Ankündigungen (neu)';

  @override
  String get loadingAnnouncements => 'Ankündigungen werden geladen...';

  @override
  String get noAnnouncements => 'Noch keine Ankündigungen';

  @override
  String get openLink => 'Link öffnen';

  @override
  String get reportBug => 'Fehler melden';

  @override
  String get bugReportDescriptionLabel => 'Was ist passiert?';

  @override
  String get bugReportDescriptionHint =>
      'Beschreibe das Problem und wie man es reproduziert';

  @override
  String get bugReportDescriptionRequired => 'Bitte beschreibe das Problem';

  @override
  String get bugReportContactLabel => 'Deine E-Mail (optional)';

  @override
  String get bugReportContactHint => 'Nur, wenn du eine Antwort möchtest';

  @override
  String get bugReportAttach => 'Bilder oder Videos anhängen';

  @override
  String bugReportAttachLimit(int max, int mb) {
    return 'Bis zu $max Dateien, insgesamt $mb MB';
  }

  @override
  String get bugReportRemoveAttachment => 'Anhang entfernen';

  @override
  String get bugReportSend => 'Bericht senden';

  @override
  String get bugReportSending => 'Wird gesendet...';

  @override
  String get bugReportSent => 'Danke! Dein Bericht wurde gesendet.';

  @override
  String get bugReportFailed =>
      'Der Bericht konnte nicht gesendet werden. Versuche es später erneut.';

  @override
  String bugReportTooMany(int max) {
    return 'Du kannst höchstens $max Dateien anhängen.';
  }

  @override
  String bugReportTooLarge(int mb) {
    return 'Die Anhänge überschreiten $mb MB.';
  }

  @override
  String get bugReportPrivacy =>
      'Der Bericht enthält App-Version, Plattform und Sprache.';

  @override
  String get rewardTargetReward => 'Zielbelohnung';

  @override
  String get rewardCarve => 'Zerlegen';

  @override
  String get rewardBrokenPart => 'Zerbrochener Teil';

  @override
  String get rewardCarveRotten => 'Zerlegen (verfault)';

  @override
  String get rewardWoundDestroyed => 'Zerstörte Wunde';

  @override
  String get rewardTemperedWoundDestroyed => 'Zerstörte Wunde (gehärtet)';

  @override
  String get rewardCarveSevered => 'Zerlegen (abgetrennt)';

  @override
  String get rewardCarveRottenSevered => 'Zerlegen (verfault, abgetrennt)';

  @override
  String get rewardCarveCrystallized => 'Zerlegen (kristallisiert)';

  @override
  String get rewardBrokenFragment => 'Zerbrochenes Fragment';

  @override
  String get maps => 'Karten';

  @override
  String get missions => 'Missionen';

  @override
  String get loadingMissions => 'Missionen werden geladen...';

  @override
  String get noMissionsFound => 'Keine Missionen gefunden';

  @override
  String get missionKindMain => 'Hauptgeschichte';

  @override
  String get missionKindSide => 'Nebengeschichte';

  @override
  String get missionKindExtra => 'Extra';

  @override
  String get missionKindOptional => 'Optionale Quests';

  @override
  String get missionKindAssignment => 'Aufträge';

  @override
  String get objectiveKindHunt => 'Jagen';

  @override
  String get objectiveKindKill => 'Erlegen';

  @override
  String get objectiveKindCapture => 'Fangen';

  @override
  String get objectiveKindCollect => 'Sammeln';

  @override
  String get objectiveKindTransport => 'Transportieren';

  @override
  String get objectiveKindArena => 'Arena';

  @override
  String get objectiveKindBossRush => 'Boss-Rush';

  @override
  String get objectiveKindRepel => 'Abwehren';

  @override
  String get missionObjective => 'Ziel';

  @override
  String get missionLocation => 'Ort';

  @override
  String get missionTargets => 'Ziele';

  @override
  String get missionTasks => 'Schritte';

  @override
  String get missionClient => 'Auftraggeber';

  @override
  String get missionLevel => 'Questlevel';

  @override
  String get missionTimeLimit => 'Zeitlimit';

  @override
  String missionMinutes(int n) {
    return '$n Min.';
  }

  @override
  String get missionLives => 'Leben';

  @override
  String get missionHunterRank => 'Jägerrang';

  @override
  String get missionMaxPlayers => 'Max. Spieler';

  @override
  String get missionRewards => 'Belohnungen';

  @override
  String get missionZenny => 'Zenny';

  @override
  String get missionHrPoints => 'JR-Punkte';

  @override
  String get missionGuildPoints => 'Gildenpunkte';

  @override
  String missionChapter(int n) {
    return 'Kapitel $n';
  }

  @override
  String get missionDropChance => 'Chance';

  @override
  String get missionKindAll => 'Alle';
}
