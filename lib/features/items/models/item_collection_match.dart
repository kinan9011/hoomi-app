/// One of the user's collections that holds a scanned item
/// (`GET /items/{id}/locate`, `GET /assets/{id}/locate`). The server only
/// lists collections the user belongs to and may view items in.
class ItemCollectionMatch {
  const ItemCollectionMatch({
    required this.groupId,
    required this.groupName,
    required this.itemId,
    required this.itemName,
  });

  factory ItemCollectionMatch.fromJson(Map<String, dynamic> json) =>
      ItemCollectionMatch(
        groupId: json['groupId'] as String? ?? '',
        groupName: json['groupName'] as String? ?? '',
        itemId: json['itemId'] as String? ?? '',
        itemName: json['itemName'] as String? ?? '',
      );

  final String groupId;
  final String groupName;
  final String itemId;
  final String itemName;
}
