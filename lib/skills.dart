class Skills {
  final List<String> abilities;
  //contactor
  Skills({required this.abilities});
//method
  void useSkill(String skillName) {
    if (abilities.contains(skillName)) {
      print('[Skills] Using skill: $skillName!');
    } else {
      print('[Skills] Skill not found: $skillName');
    }
  }

//method
  void addSkill(String newSkill) {
    if (!abilities.contains(newSkill)) {
      abilities.add(newSkill);
      print('[Skills] Learned new skill: $newSkill');
    } else {
      print('[Skills] Skill already known: $newSkill');
    }
  }

//method
  void listSkills() {
    if (abilities.isEmpty) {
      print('[Skills] No skills learned yet.');
    } else {
      print('[Skills] Known skills: ${abilities.join(', ')}');
    }
  }
}
