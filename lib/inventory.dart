class Inventory {
  final List<String> items;

  Inventory({required this.items});

  void listItems() {
    if (items.isEmpty) {
      print('[Inventory] No items found!');
    } else {
      print('[Inventory] Items: ${items.join(', ')}');
    }
  }

  void addItem(String newItem) {
    items.add(newItem);
    print('[Inventory] Added: $newItem');
  }

  void removeItem(String itemToRemove) {
    if (items.remove(itemToRemove)) {
      print('[Inventory] Removed: $itemToRemove');
    } else {
      print('[Inventory] Item not found: $itemToRemove');
    }
  }

  bool hasItem(String itemName) {
    return items.contains(itemName);
  }
}
