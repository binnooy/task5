/// Stats represent the player's health and mana.
class Stats {
  int health;
  int mana;

  Stats({this.health = 100, this.mana = 50});

  void showStats() {
    print('[Stats] Health: $health, Mana: $mana');
  }
}
