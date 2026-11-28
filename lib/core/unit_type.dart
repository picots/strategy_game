enum UnitType {
  warrior(100, 30, 1, 2, '⚔️', 'Guerrier'),
  archer(70, 25, 3, 2, '🏹', 'Archer'),
  tank(150, 20, 1, 1, '🛡️', 'Tank'),
  scout(100, 20, 1, 4, '🪬', 'Éclaireur'),
  king(120, 30, 1, 3, '👑', 'Roi'),
  kamikaze(20, 150, 11, 0, '💣', 'Kamikaze'),
  lumberjack(120, 40, 2, 1, '🪓', 'Bûcheron'),
  adventurer(90, 25, 2, 4, '🗡️', 'Aventurier');

  final int maxHealth;
  final int attack;
  final int range;
  final int movement;
  final String icon;
  final String name;

  const UnitType(
    this.maxHealth,
    this.attack,
    this.range,
    this.movement,
    this.icon,
    this.name,
  );
}
