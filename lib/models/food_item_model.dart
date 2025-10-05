class FoodItemModel {
  final String itemId;
  final String itemName;
  final String itemType;
  final String preservationMethod;
  final String storageLocation;
  final String totalAvailableQuantity;
  final String daysLeftToShelfLife;
  final String available;
  final bool isInWatchlist;

  FoodItemModel({
    required this.itemId,
    required this.itemName,
    required this.itemType,
    required this.preservationMethod,
    required this.storageLocation,
    required this.totalAvailableQuantity,
    required this.daysLeftToShelfLife,
    required this.available,
    required this.isInWatchlist,
  });
}
