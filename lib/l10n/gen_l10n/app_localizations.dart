import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('es', '419'),
    Locale('es', 'ES'),
    Locale('fr'),
    Locale('it'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MHWilds Assistant'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @locations.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get locations;

  /// No description provided for @monsters.
  ///
  /// In en, this message translates to:
  /// **'Monsters'**
  String get monsters;

  /// No description provided for @weapons.
  ///
  /// In en, this message translates to:
  /// **'Weapons'**
  String get weapons;

  /// No description provided for @armor.
  ///
  /// In en, this message translates to:
  /// **'Armor'**
  String get armor;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @decorations.
  ///
  /// In en, this message translates to:
  /// **'Decorations'**
  String get decorations;

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @talismans.
  ///
  /// In en, this message translates to:
  /// **'Talismans'**
  String get talismans;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @skillDetails.
  ///
  /// In en, this message translates to:
  /// **'Skill Details'**
  String get skillDetails;

  /// No description provided for @monsterNotFound.
  ///
  /// In en, this message translates to:
  /// **'Monster not found'**
  String get monsterNotFound;

  /// No description provided for @errorWithMessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorWithMessage(String message);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @goToStore.
  ///
  /// In en, this message translates to:
  /// **'Go to store'**
  String get goToStore;

  /// No description provided for @newVersionAvailable.
  ///
  /// In en, this message translates to:
  /// **'New version available'**
  String get newVersionAvailable;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @offDefault.
  ///
  /// In en, this message translates to:
  /// **'Off (default)'**
  String get offDefault;

  /// No description provided for @armorSets.
  ///
  /// In en, this message translates to:
  /// **'Armor Sets'**
  String get armorSets;

  /// No description provided for @menuMonstersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Database of all monsters'**
  String get menuMonstersSubtitle;

  /// No description provided for @menuLocationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore maps and camp sites'**
  String get menuLocationsSubtitle;

  /// No description provided for @menuItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Materials and resources'**
  String get menuItemsSubtitle;

  /// No description provided for @menuDecorationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Skill gems and jewels'**
  String get menuDecorationsSubtitle;

  /// No description provided for @menuTalismansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Powerful accessories'**
  String get menuTalismansSubtitle;

  /// No description provided for @menuArmorSetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Complete armor collections'**
  String get menuArmorSetsSubtitle;

  /// No description provided for @menuWeaponsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Combat weapons and tools'**
  String get menuWeaponsSubtitle;

  /// No description provided for @menuSkillsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Combat abilities and effects'**
  String get menuSkillsSubtitle;

  /// No description provided for @buildOptimizer.
  ///
  /// In en, this message translates to:
  /// **'Build optimizer'**
  String get buildOptimizer;

  /// No description provided for @buildOptimizerMenuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optimize your build and skills'**
  String get buildOptimizerMenuSubtitle;

  /// No description provided for @buildOptimizerCreditsIntro.
  ///
  /// In en, this message translates to:
  /// **'This screen integrates MH Wilds Build Optimizer as an external collaboration.'**
  String get buildOptimizerCreditsIntro;

  /// No description provided for @buildOptimizerCreditsCreator.
  ///
  /// In en, this message translates to:
  /// **'Created by Nenrikido (Nenri).'**
  String get buildOptimizerCreditsCreator;

  /// Menu title for the embedded MH Wilds Build Crafter web tool.
  ///
  /// In en, this message translates to:
  /// **'Build crafter'**
  String get buildCrafter;

  /// No description provided for @buildCrafterMenuSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan and craft builds'**
  String get buildCrafterMenuSubtitle;

  /// No description provided for @buildCrafterCreditsIntro.
  ///
  /// In en, this message translates to:
  /// **'This screen integrates MH Wilds Build Crafter as an external collaboration.'**
  String get buildCrafterCreditsIntro;

  /// No description provided for @buildCrafterCreditsCreator.
  ///
  /// In en, this message translates to:
  /// **'Created by Cay.'**
  String get buildCrafterCreditsCreator;

  /// No description provided for @buildCrafterWebViewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'WebView is not available on this platform.'**
  String get buildCrafterWebViewUnavailable;

  /// No description provided for @buildCrafterOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get buildCrafterOpenInBrowser;

  /// No description provided for @rateAppReminder.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to rate the app if you like it.'**
  String get rateAppReminder;

  /// No description provided for @understood.
  ///
  /// In en, this message translates to:
  /// **'Understood'**
  String get understood;

  /// No description provided for @web.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get web;

  /// No description provided for @updateMessageWithBoth.
  ///
  /// In en, this message translates to:
  /// **'You have version {currentVersion}. A new version ({newVersion}) is available in the store. Update to get the latest improvements and fixes.'**
  String updateMessageWithBoth(String currentVersion, String newVersion);

  /// No description provided for @updateMessageCurrentOnly.
  ///
  /// In en, this message translates to:
  /// **'You have version {currentVersion}. A new version is available in the store. Update to get the latest improvements and fixes.'**
  String updateMessageCurrentOnly(String currentVersion);

  /// No description provided for @updateMessageNewOnly.
  ///
  /// In en, this message translates to:
  /// **'A new version ({newVersion}) is available in the store. Update to get the latest improvements and fixes.'**
  String updateMessageNewOnly(String newVersion);

  /// No description provided for @updateMessageGeneric.
  ///
  /// In en, this message translates to:
  /// **'A new version is available in the store. Update to get the latest improvements and fixes.'**
  String get updateMessageGeneric;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @loadingSkills.
  ///
  /// In en, this message translates to:
  /// **'Loading skills...'**
  String get loadingSkills;

  /// No description provided for @searchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by Name'**
  String get searchByName;

  /// No description provided for @enterMonsterName.
  ///
  /// In en, this message translates to:
  /// **'Enter monster name...'**
  String get enterMonsterName;

  /// No description provided for @searchBySpecies.
  ///
  /// In en, this message translates to:
  /// **'Search by Species'**
  String get searchBySpecies;

  /// No description provided for @enterSpecies.
  ///
  /// In en, this message translates to:
  /// **'Enter species...'**
  String get enterSpecies;

  /// No description provided for @loadingMonsters.
  ///
  /// In en, this message translates to:
  /// **'Loading monsters...'**
  String get loadingMonsters;

  /// No description provided for @noMonstersFound.
  ///
  /// In en, this message translates to:
  /// **'No monsters found'**
  String get noMonstersFound;

  /// No description provided for @tryAdjustingFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters'**
  String get tryAdjustingFilters;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @rarity.
  ///
  /// In en, this message translates to:
  /// **'Rarity'**
  String get rarity;

  /// No description provided for @rarityLevel.
  ///
  /// In en, this message translates to:
  /// **'Rarity {n}'**
  String rarityLevel(int n);

  /// No description provided for @enterWeaponName.
  ///
  /// In en, this message translates to:
  /// **'Enter weapon name...'**
  String get enterWeaponName;

  /// No description provided for @enterItemName.
  ///
  /// In en, this message translates to:
  /// **'Enter item name...'**
  String get enterItemName;

  /// No description provided for @enterArmorSetName.
  ///
  /// In en, this message translates to:
  /// **'Enter armor set name...'**
  String get enterArmorSetName;

  /// No description provided for @enterTalismanName.
  ///
  /// In en, this message translates to:
  /// **'Enter talisman name...'**
  String get enterTalismanName;

  /// No description provided for @enterSkillName.
  ///
  /// In en, this message translates to:
  /// **'Enter skill name...'**
  String get enterSkillName;

  /// No description provided for @enterDecorationName.
  ///
  /// In en, this message translates to:
  /// **'Enter decoration name...'**
  String get enterDecorationName;

  /// No description provided for @loadingWeapons.
  ///
  /// In en, this message translates to:
  /// **'Loading weapons...'**
  String get loadingWeapons;

  /// No description provided for @loadingItems.
  ///
  /// In en, this message translates to:
  /// **'Loading items...'**
  String get loadingItems;

  /// No description provided for @loadingArmorSets.
  ///
  /// In en, this message translates to:
  /// **'Loading armor sets...'**
  String get loadingArmorSets;

  /// No description provided for @loadingTalismans.
  ///
  /// In en, this message translates to:
  /// **'Loading talismans...'**
  String get loadingTalismans;

  /// No description provided for @loadingDecorations.
  ///
  /// In en, this message translates to:
  /// **'Loading decorations...'**
  String get loadingDecorations;

  /// No description provided for @noWeaponsFound.
  ///
  /// In en, this message translates to:
  /// **'No weapons found'**
  String get noWeaponsFound;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @noArmorSetsFound.
  ///
  /// In en, this message translates to:
  /// **'No armor sets found'**
  String get noArmorSetsFound;

  /// No description provided for @noTalismansFound.
  ///
  /// In en, this message translates to:
  /// **'No talismans found'**
  String get noTalismansFound;

  /// No description provided for @noSkillsFound.
  ///
  /// In en, this message translates to:
  /// **'No skills found'**
  String get noSkillsFound;

  /// No description provided for @noDecorationsFound.
  ///
  /// In en, this message translates to:
  /// **'No decorations found'**
  String get noDecorationsFound;

  /// No description provided for @armorSlotHead.
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get armorSlotHead;

  /// No description provided for @armorSlotChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get armorSlotChest;

  /// No description provided for @armorSlotArms.
  ///
  /// In en, this message translates to:
  /// **'Arms'**
  String get armorSlotArms;

  /// No description provided for @armorSlotWaist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get armorSlotWaist;

  /// No description provided for @armorSlotLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get armorSlotLegs;

  /// No description provided for @typeWeapon.
  ///
  /// In en, this message translates to:
  /// **'Weapon'**
  String get typeWeapon;

  /// No description provided for @typeArmor.
  ///
  /// In en, this message translates to:
  /// **'Armor'**
  String get typeArmor;

  /// No description provided for @typeGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get typeGroup;

  /// No description provided for @typeSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get typeSet;

  /// No description provided for @weaponKindGreatSword.
  ///
  /// In en, this message translates to:
  /// **'Great Sword'**
  String get weaponKindGreatSword;

  /// No description provided for @weaponKindLongSword.
  ///
  /// In en, this message translates to:
  /// **'Long Sword'**
  String get weaponKindLongSword;

  /// No description provided for @weaponKindSwordShield.
  ///
  /// In en, this message translates to:
  /// **'Sword & Shield'**
  String get weaponKindSwordShield;

  /// No description provided for @weaponKindDualBlades.
  ///
  /// In en, this message translates to:
  /// **'Dual Blades'**
  String get weaponKindDualBlades;

  /// No description provided for @weaponKindHammer.
  ///
  /// In en, this message translates to:
  /// **'Hammer'**
  String get weaponKindHammer;

  /// No description provided for @weaponKindHuntingHorn.
  ///
  /// In en, this message translates to:
  /// **'Hunting Horn'**
  String get weaponKindHuntingHorn;

  /// No description provided for @weaponKindLance.
  ///
  /// In en, this message translates to:
  /// **'Lance'**
  String get weaponKindLance;

  /// No description provided for @weaponKindGunlance.
  ///
  /// In en, this message translates to:
  /// **'Gunlance'**
  String get weaponKindGunlance;

  /// No description provided for @weaponKindSwitchAxe.
  ///
  /// In en, this message translates to:
  /// **'Switch Axe'**
  String get weaponKindSwitchAxe;

  /// No description provided for @weaponKindChargeBlade.
  ///
  /// In en, this message translates to:
  /// **'Charge Blade'**
  String get weaponKindChargeBlade;

  /// No description provided for @weaponKindInsectGlaive.
  ///
  /// In en, this message translates to:
  /// **'Insect Glaive'**
  String get weaponKindInsectGlaive;

  /// No description provided for @weaponKindBow.
  ///
  /// In en, this message translates to:
  /// **'Bow'**
  String get weaponKindBow;

  /// No description provided for @weaponKindLightBowgun.
  ///
  /// In en, this message translates to:
  /// **'Light Bowgun'**
  String get weaponKindLightBowgun;

  /// No description provided for @weaponKindHeavyBowgun.
  ///
  /// In en, this message translates to:
  /// **'Heavy Bowgun'**
  String get weaponKindHeavyBowgun;

  /// No description provided for @pieces.
  ///
  /// In en, this message translates to:
  /// **'pieces'**
  String get pieces;

  /// No description provided for @defense.
  ///
  /// In en, this message translates to:
  /// **'Defense'**
  String get defense;

  /// No description provided for @baseDefense.
  ///
  /// In en, this message translates to:
  /// **'Base Defense'**
  String get baseDefense;

  /// No description provided for @slots.
  ///
  /// In en, this message translates to:
  /// **'Slots'**
  String get slots;

  /// No description provided for @resistances.
  ///
  /// In en, this message translates to:
  /// **'Resistances'**
  String get resistances;

  /// No description provided for @noSlots.
  ///
  /// In en, this message translates to:
  /// **'No slots'**
  String get noSlots;

  /// No description provided for @noResistances.
  ///
  /// In en, this message translates to:
  /// **'No resistances'**
  String get noResistances;

  /// No description provided for @physicalDamage.
  ///
  /// In en, this message translates to:
  /// **'Physical Damage'**
  String get physicalDamage;

  /// Weapon stat label: affinity / critical hit rate modifier (shown as a percentage in the UI).
  ///
  /// In en, this message translates to:
  /// **'Affinity'**
  String get affinity;

  /// No description provided for @sharpness.
  ///
  /// In en, this message translates to:
  /// **'Sharpness'**
  String get sharpness;

  /// No description provided for @element.
  ///
  /// In en, this message translates to:
  /// **'Element'**
  String get element;

  /// No description provided for @statusEffect.
  ///
  /// In en, this message translates to:
  /// **'Status Effect'**
  String get statusEffect;

  /// No description provided for @phial.
  ///
  /// In en, this message translates to:
  /// **'Phial'**
  String get phial;

  /// No description provided for @coatings.
  ///
  /// In en, this message translates to:
  /// **'Coatings'**
  String get coatings;

  /// No description provided for @shell.
  ///
  /// In en, this message translates to:
  /// **'Shell'**
  String get shell;

  /// No description provided for @melody.
  ///
  /// In en, this message translates to:
  /// **'Melody'**
  String get melody;

  /// No description provided for @songs.
  ///
  /// In en, this message translates to:
  /// **'songs'**
  String get songs;

  /// No description provided for @echoBubble.
  ///
  /// In en, this message translates to:
  /// **'Echo Bubble'**
  String get echoBubble;

  /// No description provided for @echoWave.
  ///
  /// In en, this message translates to:
  /// **'Echo Wave'**
  String get echoWave;

  /// No description provided for @ammo.
  ///
  /// In en, this message translates to:
  /// **'Ammo'**
  String get ammo;

  /// No description provided for @kinsect.
  ///
  /// In en, this message translates to:
  /// **'Kinsect'**
  String get kinsect;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @campsOfLevel.
  ///
  /// In en, this message translates to:
  /// **'Camps of Level {n}'**
  String campsOfLevel(int n);

  /// No description provided for @risk.
  ///
  /// In en, this message translates to:
  /// **'Risk'**
  String get risk;

  /// No description provided for @zone.
  ///
  /// In en, this message translates to:
  /// **'Zone'**
  String get zone;

  /// No description provided for @zones.
  ///
  /// In en, this message translates to:
  /// **'Zones'**
  String get zones;

  /// No description provided for @loadingMap.
  ///
  /// In en, this message translates to:
  /// **'Loading map...'**
  String get loadingMap;

  /// No description provided for @noMapImagesFound.
  ///
  /// In en, this message translates to:
  /// **'No map images found'**
  String get noMapImagesFound;

  /// No description provided for @monsterInformation.
  ///
  /// In en, this message translates to:
  /// **'Monster Information'**
  String get monsterInformation;

  /// No description provided for @species.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get species;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @huntingTips.
  ///
  /// In en, this message translates to:
  /// **'Hunting Tips'**
  String get huntingTips;

  /// No description provided for @monsterVariants.
  ///
  /// In en, this message translates to:
  /// **'Monster Variants'**
  String get monsterVariants;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @baseHealth.
  ///
  /// In en, this message translates to:
  /// **'Base Health'**
  String get baseHealth;

  /// No description provided for @sizeRange.
  ///
  /// In en, this message translates to:
  /// **'Size Range'**
  String get sizeRange;

  /// No description provided for @elements.
  ///
  /// In en, this message translates to:
  /// **'Elements'**
  String get elements;

  /// No description provided for @weaknessesAndResistances.
  ///
  /// In en, this message translates to:
  /// **'Weaknesses and Resistances'**
  String get weaknessesAndResistances;

  /// No description provided for @weaknesses.
  ///
  /// In en, this message translates to:
  /// **'Weaknesses'**
  String get weaknesses;

  /// No description provided for @noKnownWeaknesses.
  ///
  /// In en, this message translates to:
  /// **'No known weaknesses'**
  String get noKnownWeaknesses;

  /// No description provided for @noKnownResistances.
  ///
  /// In en, this message translates to:
  /// **'No known resistances'**
  String get noKnownResistances;

  /// No description provided for @highRank.
  ///
  /// In en, this message translates to:
  /// **'High Rank'**
  String get highRank;

  /// No description provided for @lowRank.
  ///
  /// In en, this message translates to:
  /// **'Low Rank'**
  String get lowRank;

  /// No description provided for @crownSizes.
  ///
  /// In en, this message translates to:
  /// **'Crown Sizes'**
  String get crownSizes;

  /// No description provided for @baseSize.
  ///
  /// In en, this message translates to:
  /// **'Base size'**
  String get baseSize;

  /// No description provided for @miniCrown.
  ///
  /// In en, this message translates to:
  /// **'Mini crown'**
  String get miniCrown;

  /// No description provided for @silverCrown.
  ///
  /// In en, this message translates to:
  /// **'Silver crown'**
  String get silverCrown;

  /// No description provided for @goldCrown.
  ///
  /// In en, this message translates to:
  /// **'Gold crown'**
  String get goldCrown;

  /// No description provided for @elementsAndAilments.
  ///
  /// In en, this message translates to:
  /// **'Elements and Ailments'**
  String get elementsAndAilments;

  /// No description provided for @monstersThatDropThisItem.
  ///
  /// In en, this message translates to:
  /// **'Monsters that drop this item:'**
  String get monstersThatDropThisItem;

  /// No description provided for @dropConditions.
  ///
  /// In en, this message translates to:
  /// **'Drop Conditions:'**
  String get dropConditions;

  /// No description provided for @craftingRecipe.
  ///
  /// In en, this message translates to:
  /// **'Crafting Recipe:'**
  String get craftingRecipe;

  /// No description provided for @requiredMaterials.
  ///
  /// In en, this message translates to:
  /// **'Required Materials:'**
  String get requiredMaterials;

  /// No description provided for @skillRanks.
  ///
  /// In en, this message translates to:
  /// **'Skill Ranks:'**
  String get skillRanks;

  /// No description provided for @rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rank;

  /// No description provided for @monsterType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get monsterType;

  /// No description provided for @monsterTypeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large monsters'**
  String get monsterTypeLarge;

  /// No description provided for @monsterTypeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small monsters'**
  String get monsterTypeSmall;

  /// No description provided for @errorLoadingSkills.
  ///
  /// In en, this message translates to:
  /// **'Error loading skills'**
  String get errorLoadingSkills;

  /// No description provided for @noSkillsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No skills available'**
  String get noSkillsAvailable;

  /// No description provided for @craftingMaterials.
  ///
  /// In en, this message translates to:
  /// **'Crafting Materials'**
  String get craftingMaterials;

  /// No description provided for @craft.
  ///
  /// In en, this message translates to:
  /// **'Craft'**
  String get craft;

  /// No description provided for @upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @defenseBonus.
  ///
  /// In en, this message translates to:
  /// **'Defense Bonus'**
  String get defenseBonus;

  /// No description provided for @elderseal.
  ///
  /// In en, this message translates to:
  /// **'Elderseal'**
  String get elderseal;

  /// No description provided for @lv.
  ///
  /// In en, this message translates to:
  /// **'Lv'**
  String get lv;

  /// No description provided for @sharpnessRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get sharpnessRed;

  /// No description provided for @sharpnessOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get sharpnessOrange;

  /// No description provided for @sharpnessYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get sharpnessYellow;

  /// No description provided for @sharpnessGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get sharpnessGreen;

  /// No description provided for @sharpnessBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get sharpnessBlue;

  /// No description provided for @sharpnessWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get sharpnessWhite;

  /// No description provided for @sharpnessPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get sharpnessPurple;

  /// No description provided for @setBonus.
  ///
  /// In en, this message translates to:
  /// **'Set Bonus:'**
  String get setBonus;

  /// No description provided for @locationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Locations:'**
  String get locationsLabel;

  /// No description provided for @breakableParts.
  ///
  /// In en, this message translates to:
  /// **'Breakable Parts'**
  String get breakableParts;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @unknownMap.
  ///
  /// In en, this message translates to:
  /// **'Unknown Map'**
  String get unknownMap;

  /// No description provided for @map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get map;

  /// No description provided for @rateAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the app?'**
  String get rateAppTitle;

  /// No description provided for @rateAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you enjoying MHWilds Assistant? Your review helps us keep improving.'**
  String get rateAppMessage;

  /// No description provided for @rateAppYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, I love it!'**
  String get rateAppYes;

  /// No description provided for @rateAppNo.
  ///
  /// In en, this message translates to:
  /// **'Not now / No'**
  String get rateAppNo;

  /// No description provided for @rateAppAction.
  ///
  /// In en, this message translates to:
  /// **'Rate application'**
  String get rateAppAction;

  /// No description provided for @speciesFangedWyvern.
  ///
  /// In en, this message translates to:
  /// **'Fanged Wyvern'**
  String get speciesFangedWyvern;

  /// No description provided for @speciesFlyingWyvern.
  ///
  /// In en, this message translates to:
  /// **'Flying Wyvern'**
  String get speciesFlyingWyvern;

  /// No description provided for @speciesBruteWyvern.
  ///
  /// In en, this message translates to:
  /// **'Brute Wyvern'**
  String get speciesBruteWyvern;

  /// No description provided for @speciesBirdWyvern.
  ///
  /// In en, this message translates to:
  /// **'Bird Wyvern'**
  String get speciesBirdWyvern;

  /// No description provided for @speciesPiscineWyvern.
  ///
  /// In en, this message translates to:
  /// **'Piscine Wyvern'**
  String get speciesPiscineWyvern;

  /// No description provided for @speciesFangedBeast.
  ///
  /// In en, this message translates to:
  /// **'Fanged Beast'**
  String get speciesFangedBeast;

  /// No description provided for @speciesElderDragon.
  ///
  /// In en, this message translates to:
  /// **'Elder Dragon'**
  String get speciesElderDragon;

  /// No description provided for @speciesRelicat.
  ///
  /// In en, this message translates to:
  /// **'Relicat'**
  String get speciesRelicat;

  /// No description provided for @speciesNeopteron.
  ///
  /// In en, this message translates to:
  /// **'Neopteron'**
  String get speciesNeopteron;

  /// No description provided for @speciesTemnoceran.
  ///
  /// In en, this message translates to:
  /// **'Temnoceran'**
  String get speciesTemnoceran;

  /// No description provided for @speciesLeviathan.
  ///
  /// In en, this message translates to:
  /// **'Leviathan'**
  String get speciesLeviathan;

  /// No description provided for @speciesAmphibian.
  ///
  /// In en, this message translates to:
  /// **'Amphibian'**
  String get speciesAmphibian;

  /// No description provided for @speciesSnakeWyvern.
  ///
  /// In en, this message translates to:
  /// **'Snake Wyvern'**
  String get speciesSnakeWyvern;

  /// No description provided for @monsterKindLarge.
  ///
  /// In en, this message translates to:
  /// **'Large Monster'**
  String get monsterKindLarge;

  /// No description provided for @monsterKindSmall.
  ///
  /// In en, this message translates to:
  /// **'Small Monster'**
  String get monsterKindSmall;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @camps.
  ///
  /// In en, this message translates to:
  /// **'Camps'**
  String get camps;

  /// No description provided for @openOptimizer.
  ///
  /// In en, this message translates to:
  /// **'Open optimizer'**
  String get openOptimizer;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @webViewNotSupported.
  ///
  /// In en, this message translates to:
  /// **'WebView is not available on this platform.'**
  String get webViewNotSupported;

  /// No description provided for @openInBrowserHint.
  ///
  /// In en, this message translates to:
  /// **'You can open the optimizer in your browser.'**
  String get openInBrowserHint;

  /// No description provided for @weaponTree.
  ///
  /// In en, this message translates to:
  /// **'Weapon Tree'**
  String get weaponTree;

  /// No description provided for @previousWeapon.
  ///
  /// In en, this message translates to:
  /// **'Upgrades from'**
  String get previousWeapon;

  /// No description provided for @upgradesTo.
  ///
  /// In en, this message translates to:
  /// **'Upgrades to'**
  String get upgradesTo;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get listView;

  /// No description provided for @treeView.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get treeView;

  /// No description provided for @treeSeries.
  ///
  /// In en, this message translates to:
  /// **'Tree Series'**
  String get treeSeries;

  /// No description provided for @enterSeriesName.
  ///
  /// In en, this message translates to:
  /// **'Enter series name...'**
  String get enterSeriesName;

  /// No description provided for @noSeries.
  ///
  /// In en, this message translates to:
  /// **'No Series'**
  String get noSeries;

  /// No description provided for @treeViewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tree View'**
  String get treeViewTooltip;

  /// No description provided for @tableViewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Table View'**
  String get tableViewTooltip;

  /// No description provided for @errorLoadingWeaponDetails.
  ///
  /// In en, this message translates to:
  /// **'Error loading weapon details'**
  String get errorLoadingWeaponDetails;

  /// No description provided for @masterRank.
  ///
  /// In en, this message translates to:
  /// **'Master Rank'**
  String get masterRank;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errorOffline.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get errorOffline;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the data. Please try again.'**
  String get errorLoadingData;

  /// Banner over cached data that could not be refreshed. {date} is the day it was downloaded.
  ///
  /// In en, this message translates to:
  /// **'Offline · data from {date}'**
  String offlineDataFrom(DateTime date);

  /// Tooltip of the help button that opens the credits of an external tool screen
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get creditsTooltip;

  /// No description provided for @elementFire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get elementFire;

  /// No description provided for @elementWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get elementWater;

  /// No description provided for @elementIce.
  ///
  /// In en, this message translates to:
  /// **'Ice'**
  String get elementIce;

  /// No description provided for @elementThunder.
  ///
  /// In en, this message translates to:
  /// **'Thunder'**
  String get elementThunder;

  /// No description provided for @elementDragon.
  ///
  /// In en, this message translates to:
  /// **'Dragon'**
  String get elementDragon;

  /// No description provided for @elementParalysis.
  ///
  /// In en, this message translates to:
  /// **'Paralysis'**
  String get elementParalysis;

  /// No description provided for @elementPoison.
  ///
  /// In en, this message translates to:
  /// **'Poison'**
  String get elementPoison;

  /// No description provided for @elementSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get elementSleep;

  /// No description provided for @elementBlastblight.
  ///
  /// In en, this message translates to:
  /// **'Blastblight'**
  String get elementBlastblight;

  /// No description provided for @elementBlast.
  ///
  /// In en, this message translates to:
  /// **'Blast'**
  String get elementBlast;

  /// No description provided for @elementFireblight.
  ///
  /// In en, this message translates to:
  /// **'Fireblight'**
  String get elementFireblight;

  /// No description provided for @elementWaterblight.
  ///
  /// In en, this message translates to:
  /// **'Waterblight'**
  String get elementWaterblight;

  /// No description provided for @elementIceblight.
  ///
  /// In en, this message translates to:
  /// **'Iceblight'**
  String get elementIceblight;

  /// No description provided for @elementThunderblight.
  ///
  /// In en, this message translates to:
  /// **'Thunderblight'**
  String get elementThunderblight;

  /// No description provided for @elementDragonblight.
  ///
  /// In en, this message translates to:
  /// **'Dragonblight'**
  String get elementDragonblight;

  /// No description provided for @elementFrostblight.
  ///
  /// In en, this message translates to:
  /// **'Frostblight'**
  String get elementFrostblight;

  /// No description provided for @elementWebbed.
  ///
  /// In en, this message translates to:
  /// **'Webbed'**
  String get elementWebbed;

  /// No description provided for @elementBleeding.
  ///
  /// In en, this message translates to:
  /// **'Bleeding'**
  String get elementBleeding;

  /// No description provided for @elementFrenzy.
  ///
  /// In en, this message translates to:
  /// **'Frenzy'**
  String get elementFrenzy;

  /// No description provided for @ailmentDescThunderblight.
  ///
  /// In en, this message translates to:
  /// **'Thunderblight is caused by the Thunder Element which increases the Hunter\'s chance of being stunned by Monster attacks.\nIt can be cured by consuming a Nulberry, or using a Cleanser Booster.'**
  String get ailmentDescThunderblight;

  /// No description provided for @ailmentDescWaterblight.
  ///
  /// In en, this message translates to:
  /// **'Waterblight is caused by the Water Element which reduces the Stamina recovery of the Hunter.\nIt can be cured by consuming a Nulberry, or using a Cleanser Booster.'**
  String get ailmentDescWaterblight;

  /// No description provided for @ailmentDescFireblight.
  ///
  /// In en, this message translates to:
  /// **'Fireblight is caused by the Fire Element which causes the hunter to lose health over time.\nIt can be cured by consuming a Nulberry. When available, players can jump into a nearby water, or roll 3 times on the ground.'**
  String get ailmentDescFireblight;

  /// No description provided for @ailmentDescIceblight.
  ///
  /// In en, this message translates to:
  /// **'Iceblight is caused by the Ice Element which increases the Stamina consumption when performing tasks such as dashing, attacking, and dodging.\nIt can be cured by consuming a Nulberry.'**
  String get ailmentDescIceblight;

  /// No description provided for @ailmentDescDragonblight.
  ///
  /// In en, this message translates to:
  /// **'Dragonblight is caused by the Dragon Element which nullifies the damaging effects and status buildup from this element.\nIt can be cured by consuming a Nulberry.'**
  String get ailmentDescDragonblight;

  /// No description provided for @ailmentDescBlast.
  ///
  /// In en, this message translates to:
  /// **'Blast is a status that marks a monster that can damage them through small explosions.\nIt can be cured with a Nulberry or by dodge-rolling up to three times.'**
  String get ailmentDescBlast;

  /// No description provided for @ailmentDescBlastblight.
  ///
  /// In en, this message translates to:
  /// **'Blastblight causes the target to explode after some time has passed, or upon receiving an impactful attack.\nIt can be cured with a Nulberry or by dodge-rolling up to three times.'**
  String get ailmentDescBlastblight;

  /// No description provided for @ailmentDescBleeding.
  ///
  /// In en, this message translates to:
  /// **'Bleeding causes the players to lose Health when performing actions such as moving, attacking, or dodging.\nIt can be cured by eating an Astera Jerky, Well-Done Steak, or Sushifish Scale, or by crouching for a few seconds.'**
  String get ailmentDescBleeding;

  /// No description provided for @ailmentDescFrenzy.
  ///
  /// In en, this message translates to:
  /// **'Frenzy will cause the Hunter to temporarily receive more damage when fully infected.\nIt can be cured by using a Nulberry.'**
  String get ailmentDescFrenzy;

  /// No description provided for @ailmentDescFrostblight.
  ///
  /// In en, this message translates to:
  /// **'Frostblight prevents the hunter from moving or acting temporarily.\nIt can be cured with a Cleanser or by having a Bind Resistance Level 3.'**
  String get ailmentDescFrostblight;

  /// No description provided for @ailmentDescWebbed.
  ///
  /// In en, this message translates to:
  /// **'Webbed prevents the hunter from moving or acting temporarily.\nIt can be cured with a Cleanser, by moving, pressing buttons, being knocked by an attack, or taking a hit.'**
  String get ailmentDescWebbed;

  /// No description provided for @ailmentDescPoison.
  ///
  /// In en, this message translates to:
  /// **'Poison gradually depletes the health of the target over time.\nThe Poison effect can be cured by Antidote, Herbal Medicine, or Herbal Powder.'**
  String get ailmentDescPoison;

  /// No description provided for @ailmentDescSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep causes the target to fall asleep which renders them susceptible to a one-time attack after.\nThe target will wake up after they receive damage.\nIt can be cured with an Energy Drink, being it by an ally or a Monster.'**
  String get ailmentDescSleep;

  /// No description provided for @ailmentDescParalysis.
  ///
  /// In en, this message translates to:
  /// **'Paralysis renders the hunter or monster immobilized and susceptible to increased damage for the duration.\nIt can be cured by impacts with large amounts of knockback, such as an upswing from a Hammer or Great Sword.'**
  String get ailmentDescParalysis;

  /// No description provided for @announcements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcements;

  /// No description provided for @announcementsNew.
  ///
  /// In en, this message translates to:
  /// **'Announcements (new)'**
  String get announcementsNew;

  /// No description provided for @loadingAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Loading announcements...'**
  String get loadingAnnouncements;

  /// No description provided for @noAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'No announcements yet'**
  String get noAnnouncements;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get openLink;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get reportBug;

  /// No description provided for @bugReportDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get bugReportDescriptionLabel;

  /// No description provided for @bugReportDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem and how to reproduce it'**
  String get bugReportDescriptionHint;

  /// No description provided for @bugReportDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Please describe the problem'**
  String get bugReportDescriptionRequired;

  /// No description provided for @bugReportContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Your email (optional)'**
  String get bugReportContactLabel;

  /// No description provided for @bugReportContactHint.
  ///
  /// In en, this message translates to:
  /// **'Only if you want a reply'**
  String get bugReportContactHint;

  /// No description provided for @bugReportAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach images or videos'**
  String get bugReportAttach;

  /// No description provided for @bugReportAttachLimit.
  ///
  /// In en, this message translates to:
  /// **'Up to {max} files, {mb} MB in total'**
  String bugReportAttachLimit(int max, int mb);

  /// No description provided for @bugReportRemoveAttachment.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get bugReportRemoveAttachment;

  /// No description provided for @bugReportSend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get bugReportSend;

  /// No description provided for @bugReportSending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get bugReportSending;

  /// No description provided for @bugReportSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your report was sent.'**
  String get bugReportSent;

  /// No description provided for @bugReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report. Try again later.'**
  String get bugReportFailed;

  /// No description provided for @bugReportTooMany.
  ///
  /// In en, this message translates to:
  /// **'You can attach at most {max} files.'**
  String bugReportTooMany(int max);

  /// No description provided for @bugReportTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Attachments exceed {mb} MB.'**
  String bugReportTooLarge(int mb);

  /// No description provided for @bugReportPrivacy.
  ///
  /// In en, this message translates to:
  /// **'The report includes the app version, platform and language.'**
  String get bugReportPrivacy;

  /// No description provided for @rewardTargetReward.
  ///
  /// In en, this message translates to:
  /// **'Target Reward'**
  String get rewardTargetReward;

  /// No description provided for @rewardCarve.
  ///
  /// In en, this message translates to:
  /// **'Carve'**
  String get rewardCarve;

  /// No description provided for @rewardBrokenPart.
  ///
  /// In en, this message translates to:
  /// **'Broken Part'**
  String get rewardBrokenPart;

  /// No description provided for @rewardCarveRotten.
  ///
  /// In en, this message translates to:
  /// **'Carve (Rotten)'**
  String get rewardCarveRotten;

  /// No description provided for @rewardWoundDestroyed.
  ///
  /// In en, this message translates to:
  /// **'Wound Destroyed'**
  String get rewardWoundDestroyed;

  /// No description provided for @rewardTemperedWoundDestroyed.
  ///
  /// In en, this message translates to:
  /// **'Wound Destroyed (Tempered)'**
  String get rewardTemperedWoundDestroyed;

  /// No description provided for @rewardCarveSevered.
  ///
  /// In en, this message translates to:
  /// **'Carve (Severed)'**
  String get rewardCarveSevered;

  /// No description provided for @rewardCarveRottenSevered.
  ///
  /// In en, this message translates to:
  /// **'Carve (Rotten, Severed)'**
  String get rewardCarveRottenSevered;

  /// No description provided for @rewardCarveCrystallized.
  ///
  /// In en, this message translates to:
  /// **'Carve (Crystallized)'**
  String get rewardCarveCrystallized;

  /// No description provided for @rewardBrokenFragment.
  ///
  /// In en, this message translates to:
  /// **'Broken Fragment'**
  String get rewardBrokenFragment;

  /// No description provided for @maps.
  ///
  /// In en, this message translates to:
  /// **'Maps'**
  String get maps;

  /// No description provided for @missions.
  ///
  /// In en, this message translates to:
  /// **'Missions'**
  String get missions;

  /// No description provided for @loadingMissions.
  ///
  /// In en, this message translates to:
  /// **'Loading missions...'**
  String get loadingMissions;

  /// No description provided for @noMissionsFound.
  ///
  /// In en, this message translates to:
  /// **'No missions found'**
  String get noMissionsFound;

  /// No description provided for @missionKindMain.
  ///
  /// In en, this message translates to:
  /// **'Main story'**
  String get missionKindMain;

  /// No description provided for @missionKindSide.
  ///
  /// In en, this message translates to:
  /// **'Side story'**
  String get missionKindSide;

  /// No description provided for @missionKindExtra.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get missionKindExtra;

  /// No description provided for @missionKindOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional quests'**
  String get missionKindOptional;

  /// No description provided for @missionKindAssignment.
  ///
  /// In en, this message translates to:
  /// **'Assignments'**
  String get missionKindAssignment;

  /// No description provided for @objectiveKindHunt.
  ///
  /// In en, this message translates to:
  /// **'Hunt'**
  String get objectiveKindHunt;

  /// No description provided for @objectiveKindKill.
  ///
  /// In en, this message translates to:
  /// **'Slay'**
  String get objectiveKindKill;

  /// No description provided for @objectiveKindCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get objectiveKindCapture;

  /// No description provided for @objectiveKindCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get objectiveKindCollect;

  /// No description provided for @objectiveKindTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get objectiveKindTransport;

  /// No description provided for @objectiveKindArena.
  ///
  /// In en, this message translates to:
  /// **'Arena'**
  String get objectiveKindArena;

  /// No description provided for @objectiveKindBossRush.
  ///
  /// In en, this message translates to:
  /// **'Boss rush'**
  String get objectiveKindBossRush;

  /// No description provided for @objectiveKindRepel.
  ///
  /// In en, this message translates to:
  /// **'Repel'**
  String get objectiveKindRepel;

  /// No description provided for @missionObjective.
  ///
  /// In en, this message translates to:
  /// **'Objective'**
  String get missionObjective;

  /// No description provided for @missionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get missionLocation;

  /// No description provided for @missionTargets.
  ///
  /// In en, this message translates to:
  /// **'Targets'**
  String get missionTargets;

  /// No description provided for @missionTasks.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get missionTasks;

  /// No description provided for @missionClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get missionClient;

  /// No description provided for @missionLevel.
  ///
  /// In en, this message translates to:
  /// **'Quest level'**
  String get missionLevel;

  /// No description provided for @missionTimeLimit.
  ///
  /// In en, this message translates to:
  /// **'Time limit'**
  String get missionTimeLimit;

  /// No description provided for @missionMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String missionMinutes(int n);

  /// No description provided for @missionLives.
  ///
  /// In en, this message translates to:
  /// **'Lives'**
  String get missionLives;

  /// No description provided for @missionHunterRank.
  ///
  /// In en, this message translates to:
  /// **'Hunter Rank'**
  String get missionHunterRank;

  /// No description provided for @missionMaxPlayers.
  ///
  /// In en, this message translates to:
  /// **'Max players'**
  String get missionMaxPlayers;

  /// No description provided for @missionRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get missionRewards;

  /// No description provided for @missionZenny.
  ///
  /// In en, this message translates to:
  /// **'Zenny'**
  String get missionZenny;

  /// No description provided for @missionHrPoints.
  ///
  /// In en, this message translates to:
  /// **'HR points'**
  String get missionHrPoints;

  /// No description provided for @missionGuildPoints.
  ///
  /// In en, this message translates to:
  /// **'Guild points'**
  String get missionGuildPoints;

  /// No description provided for @missionChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter {n}'**
  String missionChapter(int n);

  /// No description provided for @missionDropChance.
  ///
  /// In en, this message translates to:
  /// **'Drop chance'**
  String get missionDropChance;

  /// No description provided for @missionKindAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get missionKindAll;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'it',
        'pl',
        'pt'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
          case 'ES':
            return AppLocalizationsEsEs();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
