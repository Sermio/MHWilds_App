// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'MHWilds Assistant';

  @override
  String get settings => 'Configurações';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predefinido do sistema';

  @override
  String get locations => 'Localizações';

  @override
  String get monsters => 'Monstros';

  @override
  String get weapons => 'Armas';

  @override
  String get armor => 'Armadura';

  @override
  String get items => 'Itens';

  @override
  String get decorations => 'Decorações';

  @override
  String get skills => 'Habilidades';

  @override
  String get talismans => 'Talismãs';

  @override
  String get reset => 'Repor';

  @override
  String get skillDetails => 'Detalhes da habilidade';

  @override
  String get monsterNotFound => 'Monstro não encontrado';

  @override
  String errorWithMessage(String message) {
    return 'Erro: $message';
  }

  @override
  String get close => 'Fechar';

  @override
  String get goToStore => 'Ir à loja';

  @override
  String get newVersionAvailable => 'Nova versão disponível';

  @override
  String get appearance => 'Aparência';

  @override
  String get on => 'Ligado';

  @override
  String get offDefault => 'Desligado (predefinido)';

  @override
  String get armorSets => 'Armaduras';

  @override
  String get menuMonstersSubtitle => 'Base de dados de todos os monstros';

  @override
  String get menuLocationsSubtitle => 'Explore mapas e acampamentos';

  @override
  String get menuItemsSubtitle => 'Materiais e recursos';

  @override
  String get menuDecorationsSubtitle => 'Gemas e joias de habilidades';

  @override
  String get menuTalismansSubtitle => 'Acessórios poderosos';

  @override
  String get menuArmorSetsSubtitle => 'Coleções de armadura completas';

  @override
  String get menuWeaponsSubtitle => 'Armas e ferramentas de combate';

  @override
  String get menuSkillsSubtitle => 'Habilidades e efeitos de combate';

  @override
  String get buildOptimizer => 'Otimizador de build';

  @override
  String get buildOptimizerMenuSubtitle => 'Otimize sua build e habilidades';

  @override
  String get buildOptimizerCreditsIntro =>
      'Esta tela integra o MH Wilds Build Optimizer como uma colaboração externa.';

  @override
  String get buildOptimizerCreditsCreator => 'Criado por Nenrikido (Nenri).';

  @override
  String get buildCrafter => 'Criador de build';

  @override
  String get buildCrafterMenuSubtitle => 'Planeje e monte builds';

  @override
  String get buildCrafterCreditsIntro =>
      'Esta tela integra o MH Wilds Build Crafter como uma colaboração externa.';

  @override
  String get buildCrafterCreditsCreator => 'Criado por Cay.';

  @override
  String get buildCrafterWebViewUnavailable =>
      'WebView não está disponível nesta plataforma.';

  @override
  String get buildCrafterOpenInBrowser => 'Abrir no navegador';

  @override
  String get rateAppReminder =>
      'Não se esqueça de avaliar o app se você gostar.';

  @override
  String get understood => 'Entendi';

  @override
  String get web => 'Web';

  @override
  String updateMessageWithBoth(String currentVersion, String newVersion) {
    return 'Tem a versão $currentVersion. Uma nova versão ($newVersion) está disponível na loja. Atualize para as últimas melhorias e correções.';
  }

  @override
  String updateMessageCurrentOnly(String currentVersion) {
    return 'Tem a versão $currentVersion. Uma nova versão está disponível na loja. Atualize para as últimas melhorias e correções.';
  }

  @override
  String updateMessageNewOnly(String newVersion) {
    return 'Uma nova versão ($newVersion) está disponível na loja. Atualize para as últimas melhorias e correções.';
  }

  @override
  String get updateMessageGeneric =>
      'Uma nova versão está disponível na loja. Atualize para as últimas melhorias e correções.';

  @override
  String get filters => 'Filtros';

  @override
  String get loadingSkills => 'A carregar habilidades...';

  @override
  String get searchByName => 'Pesquisar por nome';

  @override
  String get enterMonsterName => 'Introduza o nome do monstro...';

  @override
  String get searchBySpecies => 'Pesquisar por espécie';

  @override
  String get enterSpecies => 'Introduza a espécie...';

  @override
  String get loadingMonsters => 'A carregar monstros...';

  @override
  String get noMonstersFound => 'Nenhum monstro encontrado';

  @override
  String get tryAdjustingFilters => 'Tente ajustar os filtros';

  @override
  String get type => 'Tipo';

  @override
  String get rarity => 'Raridade';

  @override
  String rarityLevel(int n) {
    return 'Raridade $n';
  }

  @override
  String get enterWeaponName => 'Introduza o nome da arma...';

  @override
  String get enterItemName => 'Introduza o nome do item...';

  @override
  String get enterArmorSetName => 'Introduza o nome do conjunto de armadura...';

  @override
  String get enterTalismanName => 'Introduza o nome do talismã...';

  @override
  String get enterSkillName => 'Introduza o nome da habilidade...';

  @override
  String get enterDecorationName => 'Introduza o nome da decoração...';

  @override
  String get loadingWeapons => 'A carregar armas...';

  @override
  String get loadingItems => 'A carregar itens...';

  @override
  String get loadingArmorSets => 'A carregar conjuntos de armadura...';

  @override
  String get loadingTalismans => 'A carregar talismãs...';

  @override
  String get loadingDecorations => 'A carregar decorações...';

  @override
  String get noWeaponsFound => 'Nenhuma arma encontrada';

  @override
  String get noItemsFound => 'Nenhum item encontrado';

  @override
  String get noArmorSetsFound => 'Nenhum conjunto de armadura encontrado';

  @override
  String get noTalismansFound => 'Nenhum talismã encontrado';

  @override
  String get noSkillsFound => 'Nenhuma habilidade encontrada';

  @override
  String get noDecorationsFound => 'Nenhuma decoração encontrada';

  @override
  String get armorSlotHead => 'Cabeça';

  @override
  String get armorSlotChest => 'Peito';

  @override
  String get armorSlotArms => 'Braços';

  @override
  String get armorSlotWaist => 'Cintura';

  @override
  String get armorSlotLegs => 'Pernas';

  @override
  String get typeWeapon => 'Arma';

  @override
  String get typeArmor => 'Armadura';

  @override
  String get typeGroup => 'Grupo';

  @override
  String get typeSet => 'Set';

  @override
  String get weaponKindGreatSword => 'Espadão';

  @override
  String get weaponKindLongSword => 'Espada Longa';

  @override
  String get weaponKindSwordShield => 'Espada e Escudo';

  @override
  String get weaponKindDualBlades => 'Duplas-lâminas';

  @override
  String get weaponKindHammer => 'Martelo';

  @override
  String get weaponKindHuntingHorn => 'Berrante de Caça';

  @override
  String get weaponKindLance => 'Lança';

  @override
  String get weaponKindGunlance => 'Lançarma';

  @override
  String get weaponKindSwitchAxe => 'Transmachado';

  @override
  String get weaponKindChargeBlade => 'Lâmina Dínamo';

  @override
  String get weaponKindInsectGlaive => 'Glaive Inseto';

  @override
  String get weaponKindBow => 'Arco';

  @override
  String get weaponKindLightBowgun => 'Fuzilarco Leve';

  @override
  String get weaponKindHeavyBowgun => 'Fuzilarco Pesado';

  @override
  String get pieces => 'peças';

  @override
  String get defense => 'Defesa';

  @override
  String get baseDefense => 'Defesa base';

  @override
  String get slots => 'Encantos';

  @override
  String get resistances => 'Resistências';

  @override
  String get noSlots => 'Sem encantos';

  @override
  String get noResistances => 'Sem resistências';

  @override
  String get physicalDamage => 'Dano físico';

  @override
  String get affinity => 'Afinidade';

  @override
  String get sharpness => 'Nitidez';

  @override
  String get element => 'Elemento';

  @override
  String get statusEffect => 'Efeito de status';

  @override
  String get phial => 'Frasco';

  @override
  String get coatings => 'Revestimentos';

  @override
  String get shell => 'Casca';

  @override
  String get melody => 'Melodia';

  @override
  String get songs => 'canções';

  @override
  String get echoBubble => 'Bolha de eco';

  @override
  String get echoWave => 'Onda de eco';

  @override
  String get ammo => 'Munição';

  @override
  String get kinsect => 'Inseto';

  @override
  String get level => 'Nível';

  @override
  String campsOfLevel(int n) {
    return 'Acampamentos do Nível $n';
  }

  @override
  String get risk => 'Risco';

  @override
  String get zone => 'Zona';

  @override
  String get zones => 'Zonas';

  @override
  String get loadingMap => 'Carregando mapa...';

  @override
  String get noMapImagesFound => 'Nenhuma imagem do mapa encontrada';

  @override
  String get monsterInformation => 'Informações do Monstro';

  @override
  String get species => 'Espécie';

  @override
  String get description => 'Descrição';

  @override
  String get features => 'Características';

  @override
  String get huntingTips => 'Dicas de Caça';

  @override
  String get monsterVariants => 'Variantes do Monstro';

  @override
  String get statistics => 'Estatísticas';

  @override
  String get baseHealth => 'Vida Base';

  @override
  String get sizeRange => 'Faixa de Tamanho';

  @override
  String get elements => 'Elementos';

  @override
  String get weaknessesAndResistances => 'Fraquezas e Resistências';

  @override
  String get weaknesses => 'Fraquezas';

  @override
  String get noKnownWeaknesses => 'Nenhuma fraqueza conhecida';

  @override
  String get noKnownResistances => 'Nenhuma resistência conhecida';

  @override
  String get highRank => 'Alto Rank';

  @override
  String get lowRank => 'Baixo Rank';

  @override
  String get crownSizes => 'Tamanhos de Coroa';

  @override
  String get baseSize => 'Tamanho base';

  @override
  String get miniCrown => 'Coroa mini';

  @override
  String get silverCrown => 'Coroa de prata';

  @override
  String get goldCrown => 'Coroa de ouro';

  @override
  String get elementsAndAilments => 'Elementos e Afecções';

  @override
  String get monstersThatDropThisItem => 'Monstros que soltam este item:';

  @override
  String get dropConditions => 'Condições de queda:';

  @override
  String get craftingRecipe => 'Receita de Criação:';

  @override
  String get requiredMaterials => 'Materiais Necessários:';

  @override
  String get skillRanks => 'Níveis de Habilidade:';

  @override
  String get rank => 'Rank';

  @override
  String get monsterType => 'Tipo';

  @override
  String get monsterTypeLarge => 'Monstros grandes';

  @override
  String get monsterTypeSmall => 'Monstros pequenos';

  @override
  String get errorLoadingSkills => 'Erro ao carregar habilidades';

  @override
  String get noSkillsAvailable => 'Nenhuma habilidade disponível';

  @override
  String get craftingMaterials => 'Materiais de Criação';

  @override
  String get craft => 'Criar';

  @override
  String get upgrade => 'Melhorar';

  @override
  String get defenseBonus => 'Bônus de Defesa';

  @override
  String get elderseal => 'Selos dos Antigos';

  @override
  String get lv => 'Nv';

  @override
  String get sharpnessRed => 'Vermelho';

  @override
  String get sharpnessOrange => 'Laranja';

  @override
  String get sharpnessYellow => 'Amarelo';

  @override
  String get sharpnessGreen => 'Verde';

  @override
  String get sharpnessBlue => 'Azul';

  @override
  String get sharpnessWhite => 'Branco';

  @override
  String get sharpnessPurple => 'Roxo';

  @override
  String get setBonus => 'Bônus do Set:';

  @override
  String get locationsLabel => 'Localizações:';

  @override
  String get breakableParts => 'Partes Quebráveis';

  @override
  String get unknown => 'Desconhecido';

  @override
  String get unknownMap => 'Mapa Desconhecido';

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
  String get speciesFangedWyvern => 'Wyvern de Presas';

  @override
  String get speciesFlyingWyvern => 'Wyvern Voador';

  @override
  String get speciesBruteWyvern => 'Wyvern Bruto';

  @override
  String get speciesBirdWyvern => 'Wyvern Pássaro';

  @override
  String get speciesPiscineWyvern => 'Wyvern Piscino';

  @override
  String get speciesFangedBeast => 'Fera de Presas';

  @override
  String get speciesElderDragon => 'Dragão Ancião';

  @override
  String get speciesRelicat => 'Relicat';

  @override
  String get speciesNeopteron => 'Neopteron';

  @override
  String get speciesTemnoceran => 'Temnoceran';

  @override
  String get speciesLeviathan => 'Leviatã';

  @override
  String get speciesAmphibian => 'Anfíbio';

  @override
  String get speciesSnakeWyvern => 'Wyvern Serpente';

  @override
  String get monsterKindLarge => 'Monstro Grande';

  @override
  String get monsterKindSmall => 'Monstro Pequeno';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get camps => 'Acampamentos';

  @override
  String get openOptimizer => 'Abrir otimizador';

  @override
  String get ok => 'OK';

  @override
  String get webViewNotSupported =>
      'WebView não está disponível nesta plataforma.';

  @override
  String get openInBrowserHint =>
      'Você pode abrir o otimizador no seu navegador.';

  @override
  String get weaponTree => 'Weapon Tree';

  @override
  String get previousWeapon => 'Upgrades from';

  @override
  String get upgradesTo => 'Upgrades to';

  @override
  String get listView => 'Lista';

  @override
  String get treeView => 'Árvore';

  @override
  String get treeSeries => 'Séries da árvore';

  @override
  String get enterSeriesName => 'Insira o nome da série...';

  @override
  String get noSeries => 'Sem série';

  @override
  String get treeViewTooltip => 'Vista de árvore';

  @override
  String get tableViewTooltip => 'Vista de tabela';

  @override
  String get errorLoadingWeaponDetails => 'Erro ao carregar detalhes da arma';

  @override
  String get masterRank => 'Rank Mestre';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get errorOffline =>
      'Sem ligação. Verifica a internet e tenta novamente.';

  @override
  String get errorLoadingData =>
      'Não foi possível carregar os dados. Tenta novamente.';

  @override
  String offlineDataFrom(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.Md(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Sem ligação · dados de $dateString';
  }

  @override
  String get creditsTooltip => 'Créditos';

  @override
  String get elementFire => 'Fogo';

  @override
  String get elementWater => 'Água';

  @override
  String get elementIce => 'Gelo';

  @override
  String get elementThunder => 'Trovão';

  @override
  String get elementDragon => 'Dragão';

  @override
  String get elementParalysis => 'Paralisia';

  @override
  String get elementPoison => 'Veneno';

  @override
  String get elementSleep => 'Sono';

  @override
  String get elementBlastblight => 'Explosão';

  @override
  String get elementBlast => 'Explosivo';

  @override
  String get elementFireblight => 'Praga de fogo';

  @override
  String get elementWaterblight => 'Praga de água';

  @override
  String get elementIceblight => 'Praga de gelo';

  @override
  String get elementThunderblight => 'Praga de trovão';

  @override
  String get elementDragonblight => 'Praga de dragão';

  @override
  String get elementFrostblight => 'Congelamento';

  @override
  String get elementWebbed => 'Enredado';

  @override
  String get elementBleeding => 'Sangramento';

  @override
  String get elementFrenzy => 'Frenesi';

  @override
  String get ailmentDescThunderblight =>
      'A praga de trovão é causada pelo elemento Trovão e aumenta a chance de os ataques dos monstros atordoarem o caçador.\nPode ser curada consumindo uma Nulberry ou usando um Cleanser Booster.';

  @override
  String get ailmentDescWaterblight =>
      'A praga de água é causada pelo elemento Água e reduz a recuperação de vigor do caçador.\nPode ser curada consumindo uma Nulberry ou usando um Cleanser Booster.';

  @override
  String get ailmentDescFireblight =>
      'A praga de fogo é causada pelo elemento Fogo e faz o caçador perder vida com o tempo.\nPode ser curada consumindo uma Nulberry. Se houver água por perto, dá para pular nela ou rolar 3 vezes no chão.';

  @override
  String get ailmentDescIceblight =>
      'A praga de gelo é causada pelo elemento Gelo e aumenta o consumo de vigor ao correr, atacar e esquivar.\nPode ser curada consumindo uma Nulberry.';

  @override
  String get ailmentDescDragonblight =>
      'A praga de dragão é causada pelo elemento Dragão e anula os efeitos de dano e o acúmulo de estados deste elemento.\nPode ser curada consumindo uma Nulberry.';

  @override
  String get ailmentDescBlast =>
      'Explosivo é um estado que marca um monstro e permite causar dano a ele com pequenas explosões.\nPode ser curado com uma Nulberry ou esquivando com rolamentos até três vezes.';

  @override
  String get ailmentDescBlastblight =>
      'A explosão faz o alvo explodir depois de um tempo ou ao receber um ataque forte.\nPode ser curada com uma Nulberry ou esquivando com rolamentos até três vezes.';

  @override
  String get ailmentDescBleeding =>
      'O sangramento faz o caçador perder vida ao se mover, atacar ou esquivar.\nPode ser curado comendo Astera Jerky, Well-Done Steak ou Sushifish Scale, ou agachando por alguns segundos.';

  @override
  String get ailmentDescFrenzy =>
      'O frenesi faz o caçador receber mais dano temporariamente quando totalmente infectado.\nPode ser curado usando uma Nulberry.';

  @override
  String get ailmentDescFrostblight =>
      'O congelamento impede temporariamente o caçador de se mover ou agir.\nPode ser curado com um Cleanser ou com Resistência a Imobilização nível 3.';

  @override
  String get ailmentDescWebbed =>
      'Enredado impede temporariamente o caçador de se mover ou agir.\nPode ser curado com um Cleanser, movendo-se, apertando botões, sendo empurrado por um ataque ou levando um golpe.';

  @override
  String get ailmentDescPoison =>
      'O veneno reduz gradualmente a vida do alvo com o tempo.\nPode ser curado com Antidote, Herbal Medicine ou Herbal Powder.';

  @override
  String get ailmentDescSleep =>
      'O sono faz o alvo adormecer e o deixa vulnerável a um único ataque.\nO alvo acorda ao receber dano.\nPode ser curado com um Energy Drink, usado por um aliado ou por um monstro.';

  @override
  String get ailmentDescParalysis =>
      'A paralisia imobiliza o caçador ou o monstro e o deixa vulnerável a mais dano enquanto durar.\nPode ser curada com impactos de grande repulsão, como um golpe ascendente de um Martelo ou Espada Grande.';

  @override
  String get announcements => 'Avisos';

  @override
  String get announcementsNew => 'Avisos (novo)';

  @override
  String get loadingAnnouncements => 'Carregando avisos...';

  @override
  String get noAnnouncements => 'Ainda não há avisos';

  @override
  String get openLink => 'Abrir link';

  @override
  String get reportBug => 'Reportar um erro';

  @override
  String get bugReportDescriptionLabel => 'O que aconteceu?';

  @override
  String get bugReportDescriptionHint =>
      'Descreva o problema e como reproduzi-lo';

  @override
  String get bugReportDescriptionRequired => 'Descreva o problema';

  @override
  String get bugReportContactLabel => 'Seu e-mail (opcional)';

  @override
  String get bugReportContactHint => 'Somente se quiser receber resposta';

  @override
  String get bugReportAttach => 'Anexar imagens ou vídeos';

  @override
  String bugReportAttachLimit(int max, int mb) {
    return 'Até $max arquivos, $mb MB no total';
  }

  @override
  String get bugReportRemoveAttachment => 'Remover anexo';

  @override
  String get bugReportSend => 'Enviar relatório';

  @override
  String get bugReportSending => 'Enviando...';

  @override
  String get bugReportSent => 'Obrigado! Seu relatório foi enviado.';

  @override
  String get bugReportFailed =>
      'Não foi possível enviar o relatório. Tente novamente mais tarde.';

  @override
  String bugReportTooMany(int max) {
    return 'Você pode anexar no máximo $max arquivos.';
  }

  @override
  String bugReportTooLarge(int mb) {
    return 'Os anexos excedem $mb MB.';
  }

  @override
  String get bugReportPrivacy =>
      'O relatório inclui a versão do app, a plataforma e o idioma.';

  @override
  String get rewardTargetReward => 'Recompensa de alvo';

  @override
  String get rewardCarve => 'Esquartejamento';

  @override
  String get rewardBrokenPart => 'Parte quebrada';

  @override
  String get rewardCarveRotten => 'Esquartejamento (podre)';

  @override
  String get rewardWoundDestroyed => 'Ferida destruída';

  @override
  String get rewardTemperedWoundDestroyed => 'Ferida destruída (temperado)';

  @override
  String get rewardCarveSevered => 'Esquartejamento (parte decepada)';

  @override
  String get rewardCarveRottenSevered =>
      'Esquartejamento (podre, parte decepada)';

  @override
  String get rewardCarveCrystallized => 'Esquartejamento (cristalizado)';

  @override
  String get rewardBrokenFragment => 'Fragmento quebrado';

  @override
  String get maps => 'Mapas';

  @override
  String get missions => 'Missões';

  @override
  String get loadingMissions => 'A carregar missões...';

  @override
  String get noMissionsFound => 'Nenhuma missão encontrada';

  @override
  String get missionKindMain => 'História principal';

  @override
  String get missionKindSide => 'História secundária';

  @override
  String get missionKindExtra => 'Extra';

  @override
  String get missionKindOptional => 'Missões opcionais';

  @override
  String get missionKindAssignment => 'Encomendas';

  @override
  String get objectiveKindHunt => 'Caçar';

  @override
  String get objectiveKindKill => 'Abater';

  @override
  String get objectiveKindCapture => 'Capturar';

  @override
  String get objectiveKindCollect => 'Recolher';

  @override
  String get objectiveKindTransport => 'Transportar';

  @override
  String get objectiveKindArena => 'Arena';

  @override
  String get objectiveKindBossRush => 'Sequência de chefes';

  @override
  String get objectiveKindRepel => 'Afugentar';

  @override
  String get missionObjective => 'Objetivo';

  @override
  String get missionLocation => 'Local';

  @override
  String get missionTargets => 'Alvos';

  @override
  String get missionTasks => 'Etapas';

  @override
  String get missionClient => 'Cliente';

  @override
  String get missionLevel => 'Nível da missão';

  @override
  String get missionTimeLimit => 'Limite de tempo';

  @override
  String missionMinutes(int n) {
    return '$n min';
  }

  @override
  String get missionLives => 'Vidas';

  @override
  String get missionHunterRank => 'Rank de caçador';

  @override
  String get missionMaxPlayers => 'Máx. de jogadores';

  @override
  String get missionRewards => 'Recompensas';

  @override
  String get missionZenny => 'Zenny';

  @override
  String get missionHrPoints => 'Pontos de RC';

  @override
  String get missionGuildPoints => 'Pontos da guilda';

  @override
  String missionChapter(int n) {
    return 'Capítulo $n';
  }

  @override
  String get missionDropChance => 'Probabilidade';

  @override
  String get missionKindAll => 'Todas';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'MHWilds Assistant';

  @override
  String get settings => 'Configurações';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Padrão do sistema';

  @override
  String get locations => 'Localizações';

  @override
  String get monsters => 'Monstros';

  @override
  String get weapons => 'Armas';

  @override
  String get armor => 'Armadura';

  @override
  String get items => 'Itens';

  @override
  String get decorations => 'Decorações';

  @override
  String get skills => 'Habilidades';

  @override
  String get talismans => 'Talismãs';

  @override
  String get reset => 'Redefinir';

  @override
  String get skillDetails => 'Detalhes da habilidade';

  @override
  String get monsterNotFound => 'Monstro não encontrado';

  @override
  String errorWithMessage(String message) {
    return 'Erro: $message';
  }

  @override
  String get close => 'Fechar';

  @override
  String get goToStore => 'Ir à loja';

  @override
  String get newVersionAvailable => 'Nova versão disponível';

  @override
  String get appearance => 'Aparência';

  @override
  String get on => 'Ligado';

  @override
  String get offDefault => 'Desligado (padrão)';

  @override
  String get armorSets => 'Armaduras';

  @override
  String get menuMonstersSubtitle => 'Banco de dados de todos os monstros';

  @override
  String get menuLocationsSubtitle => 'Explore mapas e acampamentos';

  @override
  String get menuItemsSubtitle => 'Materiais e recursos';

  @override
  String get menuDecorationsSubtitle => 'Gemas e joias de habilidades';

  @override
  String get menuTalismansSubtitle => 'Acessórios poderosos';

  @override
  String get menuArmorSetsSubtitle => 'Coleções de armadura completas';

  @override
  String get menuWeaponsSubtitle => 'Armas e ferramentas de combate';

  @override
  String get menuSkillsSubtitle => 'Habilidades e efeitos de combate';

  @override
  String get buildOptimizer => 'Otimizador de build';

  @override
  String get buildOptimizerMenuSubtitle => 'Otimize sua build e habilidades';

  @override
  String get buildOptimizerCreditsIntro =>
      'Esta tela integra o MH Wilds Build Optimizer como uma colaboração externa.';

  @override
  String get buildOptimizerCreditsCreator => 'Criado por Nenrikido (Nenri).';

  @override
  String get buildCrafter => 'Criador de build';

  @override
  String get buildCrafterMenuSubtitle => 'Planeje e monte builds';

  @override
  String get buildCrafterCreditsIntro =>
      'Esta tela integra o MH Wilds Build Crafter como uma colaboração externa.';

  @override
  String get buildCrafterCreditsCreator => 'Criado por Cay.';

  @override
  String get buildCrafterWebViewUnavailable =>
      'WebView não está disponível nesta plataforma.';

  @override
  String get buildCrafterOpenInBrowser => 'Abrir no navegador';

  @override
  String get rateAppReminder =>
      'Não se esqueça de avaliar o app se você gostar.';

  @override
  String get understood => 'Entendi';

  @override
  String get web => 'Web';

  @override
  String updateMessageWithBoth(String currentVersion, String newVersion) {
    return 'Você tem a versão $currentVersion. Uma nova versão ($newVersion) está disponível na loja. Atualize para as últimas melhorias e correções.';
  }

  @override
  String updateMessageCurrentOnly(String currentVersion) {
    return 'Você tem a versão $currentVersion. Uma nova versão está disponível na loja. Atualize para as últimas melhorias e correções.';
  }

  @override
  String updateMessageNewOnly(String newVersion) {
    return 'Uma nova versão ($newVersion) está disponível na loja. Atualize para as últimas melhorias e correções.';
  }

  @override
  String get updateMessageGeneric =>
      'Uma nova versão está disponível na loja. Atualize para as últimas melhorias e correções.';

  @override
  String get filters => 'Filtros';

  @override
  String get loadingSkills => 'Carregando habilidades...';

  @override
  String get searchByName => 'Pesquisar por nome';

  @override
  String get enterMonsterName => 'Digite o nome do monstro...';

  @override
  String get searchBySpecies => 'Pesquisar por espécie';

  @override
  String get enterSpecies => 'Digite a espécie...';

  @override
  String get loadingMonsters => 'Carregando monstros...';

  @override
  String get noMonstersFound => 'Nenhum monstro encontrado';

  @override
  String get tryAdjustingFilters => 'Tente ajustar os filtros';

  @override
  String get type => 'Tipo';

  @override
  String get rarity => 'Raridade';

  @override
  String rarityLevel(int n) {
    return 'Raridade $n';
  }

  @override
  String get enterWeaponName => 'Digite o nome da arma...';

  @override
  String get enterItemName => 'Digite o nome do item...';

  @override
  String get enterArmorSetName => 'Digite o nome do conjunto de armadura...';

  @override
  String get enterTalismanName => 'Digite o nome do talismã...';

  @override
  String get enterSkillName => 'Digite o nome da habilidade...';

  @override
  String get enterDecorationName => 'Digite o nome da decoração...';

  @override
  String get loadingWeapons => 'Carregando armas...';

  @override
  String get loadingItems => 'Carregando itens...';

  @override
  String get loadingArmorSets => 'Carregando conjuntos de armadura...';

  @override
  String get loadingTalismans => 'Carregando talismãs...';

  @override
  String get loadingDecorations => 'Carregando decorações...';

  @override
  String get noWeaponsFound => 'Nenhuma arma encontrada';

  @override
  String get noItemsFound => 'Nenhum item encontrado';

  @override
  String get noArmorSetsFound => 'Nenhum conjunto de armadura encontrado';

  @override
  String get noTalismansFound => 'Nenhum talismã encontrado';

  @override
  String get noSkillsFound => 'Nenhuma habilidade encontrada';

  @override
  String get noDecorationsFound => 'Nenhuma decoração encontrada';

  @override
  String get armorSlotHead => 'Cabeça';

  @override
  String get armorSlotChest => 'Peito';

  @override
  String get armorSlotArms => 'Braços';

  @override
  String get armorSlotWaist => 'Cintura';

  @override
  String get armorSlotLegs => 'Pernas';

  @override
  String get typeWeapon => 'Arma';

  @override
  String get typeArmor => 'Armadura';

  @override
  String get typeGroup => 'Grupo';

  @override
  String get typeSet => 'Set';

  @override
  String get weaponKindGreatSword => 'Espadão';

  @override
  String get weaponKindLongSword => 'Espada Longa';

  @override
  String get weaponKindSwordShield => 'Espada e Escudo';

  @override
  String get weaponKindDualBlades => 'Duplas-lâminas';

  @override
  String get weaponKindHammer => 'Martelo';

  @override
  String get weaponKindHuntingHorn => 'Berrante de Caça';

  @override
  String get weaponKindLance => 'Lança';

  @override
  String get weaponKindGunlance => 'Lançarma';

  @override
  String get weaponKindSwitchAxe => 'Transmachado';

  @override
  String get weaponKindChargeBlade => 'Lâmina Dínamo';

  @override
  String get weaponKindInsectGlaive => 'Glaive Inseto';

  @override
  String get weaponKindBow => 'Arco';

  @override
  String get weaponKindLightBowgun => 'Fuzilarco Leve';

  @override
  String get weaponKindHeavyBowgun => 'Fuzilarco Pesado';

  @override
  String get pieces => 'peças';

  @override
  String get defense => 'Defesa';

  @override
  String get baseDefense => 'Defesa base';

  @override
  String get slots => 'Encantos';

  @override
  String get resistances => 'Resistências';

  @override
  String get noSlots => 'Sem encantos';

  @override
  String get noResistances => 'Sem resistências';

  @override
  String get physicalDamage => 'Dano físico';

  @override
  String get affinity => 'Afinidade';

  @override
  String get sharpness => 'Nitidez';

  @override
  String get element => 'Elemento';

  @override
  String get statusEffect => 'Efeito de status';

  @override
  String get phial => 'Frasco';

  @override
  String get coatings => 'Revestimentos';

  @override
  String get shell => 'Casca';

  @override
  String get melody => 'Melodia';

  @override
  String get songs => 'canções';

  @override
  String get echoBubble => 'Bolha de eco';

  @override
  String get echoWave => 'Onda de eco';

  @override
  String get ammo => 'Munição';

  @override
  String get kinsect => 'Inseto';

  @override
  String get level => 'Nível';

  @override
  String campsOfLevel(int n) {
    return 'Acampamentos do Nível $n';
  }

  @override
  String get risk => 'Risco';

  @override
  String get zone => 'Zona';

  @override
  String get loadingMap => 'Carregando mapa...';

  @override
  String get noMapImagesFound => 'Nenhuma imagem do mapa encontrada';

  @override
  String get monsterInformation => 'Informações do Monstro';

  @override
  String get species => 'Espécie';

  @override
  String get description => 'Descrição';

  @override
  String get features => 'Características';

  @override
  String get huntingTips => 'Dicas de Caça';

  @override
  String get monsterVariants => 'Variantes do Monstro';

  @override
  String get statistics => 'Estatísticas';

  @override
  String get baseHealth => 'Vida Base';

  @override
  String get sizeRange => 'Faixa de Tamanho';

  @override
  String get elements => 'Elementos';

  @override
  String get weaknessesAndResistances => 'Fraquezas e Resistências';

  @override
  String get weaknesses => 'Fraquezas';

  @override
  String get noKnownWeaknesses => 'Nenhuma fraqueza conhecida';

  @override
  String get noKnownResistances => 'Nenhuma resistência conhecida';

  @override
  String get highRank => 'Alto Rank';

  @override
  String get lowRank => 'Baixo Rank';

  @override
  String get crownSizes => 'Tamanhos de Coroa';

  @override
  String get baseSize => 'Tamanho base';

  @override
  String get miniCrown => 'Coroa mini';

  @override
  String get silverCrown => 'Coroa de prata';

  @override
  String get goldCrown => 'Coroa de ouro';

  @override
  String get elementsAndAilments => 'Elementos e Afecções';

  @override
  String get monstersThatDropThisItem => 'Monstros que soltam este item:';

  @override
  String get dropConditions => 'Condições de queda:';

  @override
  String get craftingRecipe => 'Receita de Criação:';

  @override
  String get requiredMaterials => 'Materiais Necessários:';

  @override
  String get skillRanks => 'Níveis de Habilidade:';

  @override
  String get rank => 'Rank';

  @override
  String get errorLoadingSkills => 'Erro ao carregar habilidades';

  @override
  String get noSkillsAvailable => 'Nenhuma habilidade disponível';

  @override
  String get craftingMaterials => 'Materiais de Criação';

  @override
  String get craft => 'Criar';

  @override
  String get upgrade => 'Melhorar';

  @override
  String get defenseBonus => 'Bônus de Defesa';

  @override
  String get elderseal => 'Selos dos Antigos';

  @override
  String get lv => 'Nv';

  @override
  String get sharpnessRed => 'Vermelho';

  @override
  String get sharpnessOrange => 'Laranja';

  @override
  String get sharpnessYellow => 'Amarelo';

  @override
  String get sharpnessGreen => 'Verde';

  @override
  String get sharpnessBlue => 'Azul';

  @override
  String get sharpnessWhite => 'Branco';

  @override
  String get sharpnessPurple => 'Roxo';

  @override
  String get setBonus => 'Bônus do Set:';

  @override
  String get locationsLabel => 'Localizações:';

  @override
  String get breakableParts => 'Partes Quebráveis';

  @override
  String get unknown => 'Desconhecido';

  @override
  String get unknownMap => 'Mapa Desconhecido';

  @override
  String get map => 'Mapa';

  @override
  String get speciesFangedWyvern => 'Wyvern de Presas';

  @override
  String get speciesFlyingWyvern => 'Wyvern Voador';

  @override
  String get speciesBruteWyvern => 'Wyvern Bruto';

  @override
  String get speciesBirdWyvern => 'Wyvern Pássaro';

  @override
  String get speciesPiscineWyvern => 'Wyvern Piscino';

  @override
  String get speciesFangedBeast => 'Fera de Presas';

  @override
  String get speciesElderDragon => 'Dragão Ancião';

  @override
  String get speciesRelicat => 'Relicat';

  @override
  String get speciesNeopteron => 'Neopteron';

  @override
  String get speciesTemnoceran => 'Temnoceran';

  @override
  String get speciesLeviathan => 'Leviatã';

  @override
  String get speciesAmphibian => 'Anfíbio';

  @override
  String get speciesSnakeWyvern => 'Wyvern Serpente';

  @override
  String get monsterKindLarge => 'Monstro Grande';

  @override
  String get monsterKindSmall => 'Monstro Pequeno';

  @override
  String get camps => 'Acampamentos';

  @override
  String get openOptimizer => 'Abrir otimizador';

  @override
  String get ok => 'OK';

  @override
  String get webViewNotSupported =>
      'WebView não está disponível nesta plataforma.';

  @override
  String get openInBrowserHint =>
      'Você pode abrir o otimizador no seu navegador.';

  @override
  String get weaponTree => 'Árvore de Armas';

  @override
  String get previousWeapon => 'Evolui de';

  @override
  String get upgradesTo => 'Evolui para';

  @override
  String get listView => 'Lista';

  @override
  String get treeView => 'Árvore';

  @override
  String get treeSeries => 'Séries da árvore';

  @override
  String get enterSeriesName => 'Insira o nome da série...';

  @override
  String get noSeries => 'Sem série';

  @override
  String get treeViewTooltip => 'Vista de árvore';

  @override
  String get tableViewTooltip => 'Vista de tabela';

  @override
  String get errorLoadingWeaponDetails => 'Erro ao carregar detalhes da arma';

  @override
  String get masterRank => 'Rank Mestre';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get errorOffline =>
      'Sem conexão. Verifique sua internet e tente novamente.';

  @override
  String get errorLoadingData =>
      'Não foi possível carregar os dados. Tente novamente.';

  @override
  String offlineDataFrom(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.Md(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Sem conexão · dados de $dateString';
  }

  @override
  String get creditsTooltip => 'Créditos';

  @override
  String get elementFire => 'Fogo';

  @override
  String get elementWater => 'Água';

  @override
  String get elementIce => 'Gelo';

  @override
  String get elementThunder => 'Trovão';

  @override
  String get elementDragon => 'Dragão';

  @override
  String get elementParalysis => 'Paralisia';

  @override
  String get elementPoison => 'Veneno';

  @override
  String get elementSleep => 'Sono';

  @override
  String get elementBlastblight => 'Explosão';

  @override
  String get elementBlast => 'Explosivo';

  @override
  String get elementFireblight => 'Praga de fogo';

  @override
  String get elementWaterblight => 'Praga de água';

  @override
  String get elementIceblight => 'Praga de gelo';

  @override
  String get elementThunderblight => 'Praga de trovão';

  @override
  String get elementDragonblight => 'Praga de dragão';

  @override
  String get elementFrostblight => 'Congelamento';

  @override
  String get elementWebbed => 'Enredado';

  @override
  String get elementBleeding => 'Sangramento';

  @override
  String get elementFrenzy => 'Frenesi';

  @override
  String get ailmentDescThunderblight =>
      'A praga de trovão é causada pelo elemento Trovão e aumenta a chance de os ataques dos monstros atordoarem o caçador.\nPode ser curada consumindo uma Nulberry ou usando um Cleanser Booster.';

  @override
  String get ailmentDescWaterblight =>
      'A praga de água é causada pelo elemento Água e reduz a recuperação de vigor do caçador.\nPode ser curada consumindo uma Nulberry ou usando um Cleanser Booster.';

  @override
  String get ailmentDescFireblight =>
      'A praga de fogo é causada pelo elemento Fogo e faz o caçador perder vida com o tempo.\nPode ser curada consumindo uma Nulberry. Se houver água por perto, dá para pular nela ou rolar 3 vezes no chão.';

  @override
  String get ailmentDescIceblight =>
      'A praga de gelo é causada pelo elemento Gelo e aumenta o consumo de vigor ao correr, atacar e esquivar.\nPode ser curada consumindo uma Nulberry.';

  @override
  String get ailmentDescDragonblight =>
      'A praga de dragão é causada pelo elemento Dragão e anula os efeitos de dano e o acúmulo de estados deste elemento.\nPode ser curada consumindo uma Nulberry.';

  @override
  String get ailmentDescBlast =>
      'Explosivo é um estado que marca um monstro e permite causar dano a ele com pequenas explosões.\nPode ser curado com uma Nulberry ou esquivando com rolamentos até três vezes.';

  @override
  String get ailmentDescBlastblight =>
      'A explosão faz o alvo explodir depois de um tempo ou ao receber um ataque forte.\nPode ser curada com uma Nulberry ou esquivando com rolamentos até três vezes.';

  @override
  String get ailmentDescBleeding =>
      'O sangramento faz o caçador perder vida ao se mover, atacar ou esquivar.\nPode ser curado comendo Astera Jerky, Well-Done Steak ou Sushifish Scale, ou agachando por alguns segundos.';

  @override
  String get ailmentDescFrenzy =>
      'O frenesi faz o caçador receber mais dano temporariamente quando totalmente infectado.\nPode ser curado usando uma Nulberry.';

  @override
  String get ailmentDescFrostblight =>
      'O congelamento impede temporariamente o caçador de se mover ou agir.\nPode ser curado com um Cleanser ou com Resistência a Imobilização nível 3.';

  @override
  String get ailmentDescWebbed =>
      'Enredado impede temporariamente o caçador de se mover ou agir.\nPode ser curado com um Cleanser, movendo-se, apertando botões, sendo empurrado por um ataque ou levando um golpe.';

  @override
  String get ailmentDescPoison =>
      'O veneno reduz gradualmente a vida do alvo com o tempo.\nPode ser curado com Antidote, Herbal Medicine ou Herbal Powder.';

  @override
  String get ailmentDescSleep =>
      'O sono faz o alvo adormecer e o deixa vulnerável a um único ataque.\nO alvo acorda ao receber dano.\nPode ser curado com um Energy Drink, usado por um aliado ou por um monstro.';

  @override
  String get ailmentDescParalysis =>
      'A paralisia imobiliza o caçador ou o monstro e o deixa vulnerável a mais dano enquanto durar.\nPode ser curada com impactos de grande repulsão, como um golpe ascendente de um Martelo ou Espada Grande.';

  @override
  String get announcements => 'Avisos';

  @override
  String get announcementsNew => 'Avisos (novo)';

  @override
  String get loadingAnnouncements => 'Carregando avisos...';

  @override
  String get noAnnouncements => 'Ainda não há avisos';

  @override
  String get openLink => 'Abrir link';

  @override
  String get loadingMissions => 'Carregando missões...';
}
