// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'MHWilds Assistant';

  @override
  String get settings => 'Ustawienia';

  @override
  String get darkMode => 'Tryb ciemny';

  @override
  String get language => 'Język';

  @override
  String get systemDefault => 'Domyślny systemowy';

  @override
  String get locations => 'Lokalizacje';

  @override
  String get monsters => 'Potwory';

  @override
  String get weapons => 'Broń';

  @override
  String get armor => 'Zbroja';

  @override
  String get items => 'Przedmioty';

  @override
  String get decorations => 'Dekoracje';

  @override
  String get skills => 'Umiejętności';

  @override
  String get talismans => 'Talismany';

  @override
  String get reset => 'Resetuj';

  @override
  String get skillDetails => 'Szczegóły umiejętności';

  @override
  String get monsterNotFound => 'Nie znaleziono potwora';

  @override
  String errorWithMessage(String message) {
    return 'Błąd: $message';
  }

  @override
  String get close => 'Zamknij';

  @override
  String get goToStore => 'Przejdź do sklepu';

  @override
  String get newVersionAvailable => 'Dostępna nowa wersja';

  @override
  String get appearance => 'Wygląd';

  @override
  String get on => 'Wł.';

  @override
  String get offDefault => 'Wył. (domyślnie)';

  @override
  String get armorSets => 'Zestawy zbroi';

  @override
  String get menuMonstersSubtitle => 'Baza wszystkich potworów';

  @override
  String get menuLocationsSubtitle => 'Eksploruj mapy i obozy';

  @override
  String get menuItemsSubtitle => 'Materiały i zasoby';

  @override
  String get menuDecorationsSubtitle => 'Klejnoty i kamienie umiejętności';

  @override
  String get menuTalismansSubtitle => 'Potężne akcesoria';

  @override
  String get menuArmorSetsSubtitle => 'Pełne kolekcje zbroi';

  @override
  String get menuWeaponsSubtitle => 'Broń i narzędzia bojowe';

  @override
  String get menuSkillsSubtitle => 'Umiejętności i efekty bojowe';

  @override
  String get buildOptimizer => 'Optymalizator buildu';

  @override
  String get buildOptimizerMenuSubtitle =>
      'Optymalizuj swój build i umiejętności';

  @override
  String get buildOptimizerCreditsIntro =>
      'Ten ekran integruje MH Wilds Build Optimizer jako zewnętrzną współpracę.';

  @override
  String get buildOptimizerCreditsCreator =>
      'Stworzony przez Nenrikido (Nenri).';

  @override
  String get buildCrafter => 'Kreator buildu';

  @override
  String get buildCrafterMenuSubtitle => 'Planuj i twórz buildy';

  @override
  String get buildCrafterCreditsIntro =>
      'Ten ekran integruje MH Wilds Build Crafter jako zewnętrzną współpracę.';

  @override
  String get buildCrafterCreditsCreator => 'Stworzony przez Cay.';

  @override
  String get buildCrafterWebViewUnavailable =>
      'WebView nie jest dostępny na tej platformie.';

  @override
  String get buildCrafterOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String get rateAppReminder =>
      'Nie zapomnij ocenić aplikacji, jeśli Ci się podoba.';

  @override
  String get understood => 'Rozumiem';

  @override
  String get web => 'Web';

  @override
  String updateMessageWithBoth(String currentVersion, String newVersion) {
    return 'Masz wersję $currentVersion. Nowa wersja ($newVersion) jest dostępna w sklepie. Zaktualizuj, aby uzyskać najnowsze ulepszenia i poprawki.';
  }

  @override
  String updateMessageCurrentOnly(String currentVersion) {
    return 'Masz wersję $currentVersion. Nowa wersja jest dostępna w sklepie. Zaktualizuj, aby uzyskać najnowsze ulepszenia i poprawki.';
  }

  @override
  String updateMessageNewOnly(String newVersion) {
    return 'Nowa wersja ($newVersion) jest dostępna w sklepie. Zaktualizuj, aby uzyskać najnowsze ulepszenia i poprawki.';
  }

  @override
  String get updateMessageGeneric =>
      'Nowa wersja jest dostępna w sklepie. Zaktualizuj, aby uzyskać najnowsze ulepszenia i poprawki.';

  @override
  String get filters => 'Filtry';

  @override
  String get loadingSkills => 'Ładowanie umiejętności...';

  @override
  String get searchByName => 'Szukaj po nazwie';

  @override
  String get enterMonsterName => 'Wprowadź nazwę potwora...';

  @override
  String get searchBySpecies => 'Szukaj po gatunku';

  @override
  String get enterSpecies => 'Wprowadź gatunek...';

  @override
  String get loadingMonsters => 'Ładowanie potworów...';

  @override
  String get noMonstersFound => 'Nie znaleziono potworów';

  @override
  String get tryAdjustingFilters => 'Spróbuj dostosować filtry';

  @override
  String get type => 'Typ';

  @override
  String get rarity => 'Rzadkość';

  @override
  String rarityLevel(int n) {
    return 'Rzadkość $n';
  }

  @override
  String get enterWeaponName => 'Wprowadź nazwę broni...';

  @override
  String get enterItemName => 'Wprowadź nazwę przedmiotu...';

  @override
  String get enterArmorSetName => 'Wprowadź nazwę zestawu zbroi...';

  @override
  String get enterTalismanName => 'Wprowadź nazwę talizmanu...';

  @override
  String get enterSkillName => 'Wprowadź nazwę umiejętności...';

  @override
  String get enterDecorationName => 'Wprowadź nazwę dekoracji...';

  @override
  String get loadingWeapons => 'Ładowanie broni...';

  @override
  String get loadingItems => 'Ładowanie przedmiotów...';

  @override
  String get loadingArmorSets => 'Ładowanie zestawów zbroi...';

  @override
  String get loadingTalismans => 'Ładowanie talizmanów...';

  @override
  String get loadingDecorations => 'Ładowanie dekoracji...';

  @override
  String get noWeaponsFound => 'Nie znaleziono broni';

  @override
  String get noItemsFound => 'Nie znaleziono przedmiotów';

  @override
  String get noArmorSetsFound => 'Nie znaleziono zestawów zbroi';

  @override
  String get noTalismansFound => 'Nie znaleziono talizmanów';

  @override
  String get noSkillsFound => 'Nie znaleziono umiejętności';

  @override
  String get noDecorationsFound => 'Nie znaleziono dekoracji';

  @override
  String get armorSlotHead => 'Głowa';

  @override
  String get armorSlotChest => 'Klatka';

  @override
  String get armorSlotArms => 'Ręce';

  @override
  String get armorSlotWaist => 'Pas';

  @override
  String get armorSlotLegs => 'Nogi';

  @override
  String get typeWeapon => 'Broń';

  @override
  String get typeArmor => 'Zbroja';

  @override
  String get typeGroup => 'Grupa';

  @override
  String get typeSet => 'Set';

  @override
  String get weaponKindGreatSword => 'Miecz dwuręczny';

  @override
  String get weaponKindLongSword => 'Miecz długi';

  @override
  String get weaponKindSwordShield => 'Miecz i tarcza';

  @override
  String get weaponKindDualBlades => 'Bliźniacze ostrza';

  @override
  String get weaponKindHammer => 'Młot';

  @override
  String get weaponKindHuntingHorn => 'Róg łowiecki';

  @override
  String get weaponKindLance => 'Lanca';

  @override
  String get weaponKindGunlance => 'Lancopał';

  @override
  String get weaponKindSwitchAxe => 'Topór sprężynowy';

  @override
  String get weaponKindChargeBlade => 'Ładowane ostrze';

  @override
  String get weaponKindInsectGlaive => 'Owadzia glewia';

  @override
  String get weaponKindBow => 'Łuk';

  @override
  String get weaponKindLightBowgun => 'Lekkie łukodziałko';

  @override
  String get weaponKindHeavyBowgun => 'Ciężkie łukodziałko';

  @override
  String get pieces => 'części';

  @override
  String get defense => 'Obrona';

  @override
  String get baseDefense => 'Obrona bazowa';

  @override
  String get slots => 'Gniazda';

  @override
  String get resistances => 'Odporności';

  @override
  String get noSlots => 'Brak gniazd';

  @override
  String get noResistances => 'Brak odporności';

  @override
  String get physicalDamage => 'Obrażenia fizyczne';

  @override
  String get affinity => 'Powinowactwo';

  @override
  String get sharpness => 'Ostrość';

  @override
  String get element => 'Element';

  @override
  String get statusEffect => 'Efekt statusu';

  @override
  String get phial => 'Fiolka';

  @override
  String get coatings => 'Powłoki';

  @override
  String get shell => 'Pocisk';

  @override
  String get melody => 'Melodia';

  @override
  String get songs => 'piosenki';

  @override
  String get echoBubble => 'Bańka echa';

  @override
  String get echoWave => 'Fala echa';

  @override
  String get ammo => 'Amunicja';

  @override
  String get kinsect => 'Owad';

  @override
  String get level => 'Poziom';

  @override
  String campsOfLevel(int n) {
    return 'Obozy Poziomu $n';
  }

  @override
  String get risk => 'Ryzyko';

  @override
  String get zone => 'Strefa';

  @override
  String get zones => 'Strefy';

  @override
  String get loadingMap => 'Ładowanie mapy...';

  @override
  String get noMapImagesFound => 'Nie znaleziono obrazów mapy';

  @override
  String get monsterInformation => 'Informacje o Potworze';

  @override
  String get species => 'Gatunek';

  @override
  String get description => 'Opis';

  @override
  String get features => 'Cechy';

  @override
  String get huntingTips => 'Wskazówki Łowieckie';

  @override
  String get monsterVariants => 'Warianty Potwora';

  @override
  String get statistics => 'Statystyki';

  @override
  String get baseHealth => 'Podstawowe Zdrowie';

  @override
  String get sizeRange => 'Zakres Rozmiaru';

  @override
  String get elements => 'Żywioły';

  @override
  String get weaknessesAndResistances => 'Słabości i Odporności';

  @override
  String get weaknesses => 'Słabości';

  @override
  String get noKnownWeaknesses => 'Brak znanych słabości';

  @override
  String get noKnownResistances => 'Brak znanych odporności';

  @override
  String get highRank => 'Wysoka Ranga';

  @override
  String get lowRank => 'Niska Ranga';

  @override
  String get crownSizes => 'Rozmiary Koron';

  @override
  String get baseSize => 'Rozmiar podstawowy';

  @override
  String get miniCrown => 'Mini korona';

  @override
  String get silverCrown => 'Srebrna korona';

  @override
  String get goldCrown => 'Złota korona';

  @override
  String get elementsAndAilments => 'Żywioły i Dolegliwości';

  @override
  String get monstersThatDropThisItem =>
      'Potwory, które upuszczają ten przedmiot:';

  @override
  String get dropConditions => 'Warunki upuszczenia:';

  @override
  String get craftingRecipe => 'Przepis na Wytworzenie:';

  @override
  String get requiredMaterials => 'Wymagane Materiały:';

  @override
  String get skillRanks => 'Rangi Umiejętności:';

  @override
  String get rank => 'Ranga';

  @override
  String get monsterType => 'Typ';

  @override
  String get monsterTypeLarge => 'Duże potwory';

  @override
  String get monsterTypeSmall => 'Małe potwory';

  @override
  String get errorLoadingSkills => 'Błąd podczas ładowania umiejętności';

  @override
  String get noSkillsAvailable => 'Brak dostępnych umiejętności';

  @override
  String get craftingMaterials => 'Materiały do Wytworzenia';

  @override
  String get craft => 'Wytwórz';

  @override
  String get upgrade => 'Ulepsz';

  @override
  String get defenseBonus => 'Bonus Obrony';

  @override
  String get elderseal => 'Pieczęć Starszych';

  @override
  String get lv => 'Poziom';

  @override
  String get sharpnessRed => 'Czerwony';

  @override
  String get sharpnessOrange => 'Pomarańczowy';

  @override
  String get sharpnessYellow => 'Żółty';

  @override
  String get sharpnessGreen => 'Zielony';

  @override
  String get sharpnessBlue => 'Niebieski';

  @override
  String get sharpnessWhite => 'Biały';

  @override
  String get sharpnessPurple => 'Fioletowy';

  @override
  String get setBonus => 'Bonus Zestawu:';

  @override
  String get locationsLabel => 'Lokalizacje:';

  @override
  String get breakableParts => 'Łamiące Się Części';

  @override
  String get unknown => 'Nieznane';

  @override
  String get unknownMap => 'Nieznana Mapa';

  @override
  String get map => 'Mapa';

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
  String get speciesFangedWyvern => 'Wyverna kłowa';

  @override
  String get speciesFlyingWyvern => 'Wyverna latająca';

  @override
  String get speciesBruteWyvern => 'Wyverna brutalna';

  @override
  String get speciesBirdWyvern => 'Wyverna ptasia';

  @override
  String get speciesPiscineWyvern => 'Wyverna rybia';

  @override
  String get speciesFangedBeast => 'Kłowa bestia';

  @override
  String get speciesElderDragon => 'Starszy smok';

  @override
  String get speciesRelicat => 'Relicat';

  @override
  String get speciesNeopteron => 'Neopteron';

  @override
  String get speciesTemnoceran => 'Temnoceran';

  @override
  String get speciesLeviathan => 'Lewiatan';

  @override
  String get speciesAmphibian => 'Płaz';

  @override
  String get speciesSnakeWyvern => 'Wyverna wężowa';

  @override
  String get monsterKindLarge => 'Duży potwór';

  @override
  String get monsterKindSmall => 'Mały potwór';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get camps => 'Obozy';

  @override
  String get openOptimizer => 'Otwórz optymalizator';

  @override
  String get ok => 'OK';

  @override
  String get webViewNotSupported =>
      'WebView nie jest dostępne na tej platformie.';

  @override
  String get openInBrowserHint =>
      'Możesz otworzyć optymalizator w przeglądarce.';

  @override
  String get weaponTree => 'Weapon Tree';

  @override
  String get previousWeapon => 'Upgrades from';

  @override
  String get upgradesTo => 'Upgrades to';

  @override
  String get listView => 'Lista';

  @override
  String get treeView => 'Drzewo';

  @override
  String get treeSeries => 'Serie drzewa';

  @override
  String get enterSeriesName => 'Wpisz nazwę serii...';

  @override
  String get noSeries => 'Brak serii';

  @override
  String get treeViewTooltip => 'Widok drzewa';

  @override
  String get tableViewTooltip => 'Widok tabeli';

  @override
  String get errorLoadingWeaponDetails =>
      'Błąd podczas ładowania szczegółów broni';

  @override
  String get masterRank => 'Mistrzowska ranga';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get errorOffline =>
      'Brak połączenia. Sprawdź internet i spróbuj ponownie.';

  @override
  String get errorLoadingData =>
      'Nie udało się wczytać danych. Spróbuj ponownie.';

  @override
  String offlineDataFrom(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.Md(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Offline · dane z $dateString';
  }

  @override
  String get creditsTooltip => 'Autorzy';

  @override
  String get elementFire => 'Ogień';

  @override
  String get elementWater => 'Woda';

  @override
  String get elementIce => 'Lód';

  @override
  String get elementThunder => 'Piorun';

  @override
  String get elementDragon => 'Smok';

  @override
  String get elementParalysis => 'Paraliż';

  @override
  String get elementPoison => 'Trucizna';

  @override
  String get elementSleep => 'Sen';

  @override
  String get elementBlastblight => 'Wybuch';

  @override
  String get elementBlast => 'Wybuchowy';

  @override
  String get elementFireblight => 'Plaga ognia';

  @override
  String get elementWaterblight => 'Plaga wody';

  @override
  String get elementIceblight => 'Plaga lodu';

  @override
  String get elementThunderblight => 'Plaga pioruna';

  @override
  String get elementDragonblight => 'Plaga smoka';

  @override
  String get elementFrostblight => 'Przemarznięcie';

  @override
  String get elementWebbed => 'Oplątany';

  @override
  String get elementBleeding => 'Krwawienie';

  @override
  String get elementFrenzy => 'Szał';

  @override
  String get ailmentDescThunderblight =>
      'Plaga pioruna jest wywoływana przez żywioł Pioruna i zwiększa szansę ogłuszenia łowcy atakami potworów.\nMożna ją wyleczyć, zjadając Nulberry lub używając Cleanser Booster.';

  @override
  String get ailmentDescWaterblight =>
      'Plaga wody jest wywoływana przez żywioł Wody i zmniejsza regenerację wytrzymałości łowcy.\nMożna ją wyleczyć, zjadając Nulberry lub używając Cleanser Booster.';

  @override
  String get ailmentDescFireblight =>
      'Plaga ognia jest wywoływana przez żywioł Ognia i powoduje stopniową utratę zdrowia przez łowcę.\nMożna ją wyleczyć, zjadając Nulberry. Jeśli w pobliżu jest woda, można do niej wskoczyć lub 3 razy przetoczyć się po ziemi.';

  @override
  String get ailmentDescIceblight =>
      'Plaga lodu jest wywoływana przez żywioł Lodu i zwiększa zużycie wytrzymałości podczas biegu, ataków i uników.\nMożna ją wyleczyć, zjadając Nulberry.';

  @override
  String get ailmentDescDragonblight =>
      'Plaga smoka jest wywoływana przez żywioł Smoka i znosi obrażenia oraz narastanie statusów tego żywiołu.\nMożna ją wyleczyć, zjadając Nulberry.';

  @override
  String get ailmentDescBlast =>
      'Wybuchowy to status, który oznacza potwora i pozwala zadawać mu obrażenia małymi wybuchami.\nMożna go wyleczyć za pomocą Nulberry lub unikając toczeniem do trzech razy.';

  @override
  String get ailmentDescBlastblight =>
      'Wybuch sprawia, że cel eksploduje po pewnym czasie lub po otrzymaniu silnego ataku.\nMożna go wyleczyć za pomocą Nulberry lub unikając toczeniem do trzech razy.';

  @override
  String get ailmentDescBleeding =>
      'Krwawienie powoduje utratę zdrowia przez łowcę podczas ruchu, ataków lub uników.\nMożna je wyleczyć, jedząc Astera Jerky, Well-Done Steak lub Sushifish Scale albo kucając przez kilka sekund.';

  @override
  String get ailmentDescFrenzy =>
      'Szał sprawia, że łowca tymczasowo otrzymuje większe obrażenia, gdy jest w pełni zarażony.\nMożna go wyleczyć za pomocą Nulberry.';

  @override
  String get ailmentDescFrostblight =>
      'Przemarznięcie tymczasowo uniemożliwia łowcy ruch i działanie.\nMożna je wyleczyć za pomocą Cleanser lub odporności na unieruchomienie poziomu 3.';

  @override
  String get ailmentDescWebbed =>
      'Oplątany tymczasowo uniemożliwia łowcy ruch i działanie.\nMożna się uwolnić za pomocą Cleanser, poruszając się, naciskając przyciski, przez odrzucenie atakiem lub otrzymanie ciosu.';

  @override
  String get ailmentDescPoison =>
      'Trucizna stopniowo zmniejsza zdrowie celu.\nMożna ją wyleczyć za pomocą Antidote, Herbal Medicine lub Herbal Powder.';

  @override
  String get ailmentDescSleep =>
      'Sen usypia cel, który staje się podatny na jednorazowy atak.\nCel budzi się po otrzymaniu obrażeń.\nMożna go wybudzić za pomocą Energy Drink, użytego przez sojusznika lub potwora.';

  @override
  String get ailmentDescParalysis =>
      'Paraliż unieruchamia łowcę lub potwora i naraża go na zwiększone obrażenia przez czas trwania.\nMożna go przerwać uderzeniami z dużym odrzutem, np. uderzeniem w górę Młotem lub Wielkim Mieczem.';

  @override
  String get announcements => 'Ogłoszenia';

  @override
  String get announcementsNew => 'Ogłoszenia (nowe)';

  @override
  String get loadingAnnouncements => 'Ładowanie ogłoszeń...';

  @override
  String get noAnnouncements => 'Brak ogłoszeń';

  @override
  String get openLink => 'Otwórz link';

  @override
  String get reportBug => 'Zgłoś błąd';

  @override
  String get bugReportDescriptionLabel => 'Co się stało?';

  @override
  String get bugReportDescriptionHint => 'Opisz problem i jak go odtworzyć';

  @override
  String get bugReportDescriptionRequired => 'Opisz problem';

  @override
  String get bugReportContactLabel => 'Twój e-mail (opcjonalnie)';

  @override
  String get bugReportContactHint => 'Tylko jeśli chcesz otrzymać odpowiedź';

  @override
  String get bugReportAttach => 'Dołącz zdjęcia lub filmy';

  @override
  String bugReportAttachLimit(int max, int mb) {
    return 'Do $max plików, łącznie $mb MB';
  }

  @override
  String get bugReportRemoveAttachment => 'Usuń załącznik';

  @override
  String get bugReportSend => 'Wyślij zgłoszenie';

  @override
  String get bugReportSending => 'Wysyłanie...';

  @override
  String get bugReportSent => 'Dziękujemy! Zgłoszenie zostało wysłane.';

  @override
  String get bugReportFailed =>
      'Nie udało się wysłać zgłoszenia. Spróbuj później.';

  @override
  String bugReportTooMany(int max) {
    return 'Możesz dołączyć maksymalnie $max plików.';
  }

  @override
  String bugReportTooLarge(int mb) {
    return 'Załączniki przekraczają $mb MB.';
  }

  @override
  String get bugReportPrivacy =>
      'Zgłoszenie zawiera wersję aplikacji, platformę i język.';

  @override
  String get rewardTargetReward => 'Nagroda za cel';

  @override
  String get rewardCarve => 'Skórowanie';

  @override
  String get rewardBrokenPart => 'Złamana część';

  @override
  String get rewardCarveRotten => 'Skórowanie (zgniłe)';

  @override
  String get rewardWoundDestroyed => 'Zniszczona rana';

  @override
  String get rewardTemperedWoundDestroyed => 'Zniszczona rana (zahartowany)';

  @override
  String get rewardCarveSevered => 'Skórowanie (odcięta część)';

  @override
  String get rewardCarveRottenSevered => 'Skórowanie (zgniłe, odcięta część)';

  @override
  String get rewardCarveCrystallized => 'Skórowanie (skrystalizowane)';

  @override
  String get rewardBrokenFragment => 'Złamany fragment';

  @override
  String get maps => 'Mapy';

  @override
  String get missions => 'Misje';

  @override
  String get loadingMissions => 'Ładowanie misji...';

  @override
  String get noMissionsFound => 'Nie znaleziono misji';

  @override
  String get missionKindMain => 'Główna fabuła';

  @override
  String get missionKindSide => 'Fabuła poboczna';

  @override
  String get missionKindExtra => 'Dodatkowe';

  @override
  String get missionKindOptional => 'Zadania opcjonalne';

  @override
  String get missionKindAssignment => 'Zlecenia';

  @override
  String get objectiveKindHunt => 'Poluj';

  @override
  String get objectiveKindKill => 'Zgładź';

  @override
  String get objectiveKindCapture => 'Schwytaj';

  @override
  String get objectiveKindCollect => 'Zbierz';

  @override
  String get objectiveKindTransport => 'Transportuj';

  @override
  String get objectiveKindArena => 'Arena';

  @override
  String get objectiveKindBossRush => 'Seria bossów';

  @override
  String get objectiveKindRepel => 'Odeprzyj';

  @override
  String get missionObjective => 'Cel';

  @override
  String get missionLocation => 'Lokacja';

  @override
  String get missionTargets => 'Cele';

  @override
  String get missionTasks => 'Etapy';

  @override
  String get missionClient => 'Zleceniodawca';

  @override
  String get missionLevel => 'Poziom zadania';

  @override
  String get missionTimeLimit => 'Limit czasu';

  @override
  String missionMinutes(int n) {
    return '$n min';
  }

  @override
  String get missionLives => 'Życia';

  @override
  String get missionHunterRank => 'Ranga łowcy';

  @override
  String get missionMaxPlayers => 'Maks. graczy';

  @override
  String get missionRewards => 'Nagrody';

  @override
  String get missionZenny => 'Zeny';

  @override
  String get missionHrPoints => 'Punkty RŁ';

  @override
  String get missionGuildPoints => 'Punkty gildii';

  @override
  String missionChapter(int n) {
    return 'Rozdział $n';
  }

  @override
  String get missionDropChance => 'Szansa';

  @override
  String get missionKindAll => 'Wszystkie';
}
