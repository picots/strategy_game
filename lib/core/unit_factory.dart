import 'package:strategy_game/core/unit.dart';
import 'package:strategy_game/core/unit_type.dart';
import 'package:strategy_game/core/player.dart';

List<Unit> createUnits() {
  List<Unit> units = [];
  for (var col = 0; col < 8; col++) {
    if (col < 2 || col > 5) {
      _createUnits(units, UnitType.tank, 0, col);
      _createUnits(units, UnitType.archer, 1, col);
    } else {
      _createSpecials(units, col);
      _createUnits(units, UnitType.warrior, 1, col);
    }
  }
  return units;
}

void _createUnits(List<Unit> units, UnitType type, int row, int col) {
  units.addAll([
    Unit(
      type: type,
      owner: Player.one,
      health: type.maxHealth,
      row: row,
      col: col,
    ),
    Unit(
      type: type,
      owner: Player.two,
      health: type.maxHealth,
      row: 7 - row,
      col: col,
    ),
  ]);
}

void _createSpecials(List<Unit> units, int col) {
  switch (col) {
    case 2:
      _createUnits(units, UnitType.adventurer, 0, col);
    case 3:
      _createUnits(units, UnitType.kamikaze, 0, col);
    case 4:
      _createUnits(units, UnitType.king, 0, col);
    case 5:
      _createUnits(units, UnitType.lumberjack, 0, col);
    default:
      throw ArgumentError("Column out of range");
  }
}
