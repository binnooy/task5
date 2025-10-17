import 'game-player.dart';
import 'inventory.dart';
import 'stats.dart';
import 'skills.dart';

void main() {
  // mao ni kung ikw ang gameplayer part instances
  var inventory = Inventory(items: ['Potion', 'Bow']);
  var stats = Stats(health: 85, mana: 40);
  var skills = Skills(abilities: ['Arrow Shot', 'Stealth']);

  //  container with constructor injection
  var player = GamePlayer(
    name: 'ArcherX',
    inventory: inventory,
    stats: stats,
    skills: skills,
  );

  // Demonstrate delegation
  //methods
  print('--- Demo: showStatus ---');
  player.showStatus();

  print('--- Demo: performAction ---');
  player.performAction('Arrow Shot');

  print('--- Demo: performAction (unknown skill) ---');
  player.performAction('Fireball');

  print('--- Demo: add new skill ---');
  skills.addSkill('Fireball');
  skills.listSkills();

  print('--- Demo: add/remove inventory item ---');
  inventory.addItem('Elixir');
  inventory.removeItem('Potion');
  inventory.listItems();
}
