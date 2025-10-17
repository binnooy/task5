import 'inventory.dart';
import 'stats.dart';
import 'skills.dart';

class GamePlayer {
  final String name;
  final Inventory inventory;
  final Stats stats;
  final Skills skills;

  GamePlayer({
    required this.name,
    required this.inventory,
    required this.stats,
    required this.skills,
  });

  void showStatus() {
    print('[GamePlayer] $name checking status...');
    stats.showStats();
    inventory.listItems();
    print('');
  }

  void performAction(String skillName) {
    print('[GamePlayer] $name performing action...');
    skills.useSkill(skillName);
    print('');
  }
}
