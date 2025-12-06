class ShoppingItem {
  final String id;
  final String houseId;
  final String title;
  final String? description;
  final double price;
  final bool isCompleted;
  final String addedBy;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String category; // e.g., 'Thực phẩm', 'Đồ dùng', v.v.
  final String? assignedTo;

  ShoppingItem({
    required this.id,
    required this.houseId,
    required this.title,
    this.description,
    required this.price,
    required this.isCompleted,
    required this.addedBy,
    required this.createdAt,
    this.completedAt,
    required this.category,
    this.assignedTo,
  });

  factory ShoppingItem.fromJson(Map<String, dynamic> json) {
    return ShoppingItem(
      id: json['id'] as String,
      houseId: json['houseId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      price: (json['price'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool,
      addedBy: json['addedBy'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null 
          ? DateTime.parse(json['completedAt'] as String) 
          : null,
      category: json['category'] as String,
      assignedTo: json['assignedTo'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'houseId': houseId,
      'title': title,
      'description': description,
      'price': price,
      'isCompleted': isCompleted,
      'addedBy': addedBy,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'category': category,
      'assignedTo': assignedTo,
    };
  }

  ShoppingItem copyWith({
    String? id,
    String? houseId,
    String? title,
    String? description,
    double? price,
    bool? isCompleted,
    String? addedBy,
    DateTime? createdAt,
    DateTime? completedAt,
    String? category,
    String? assignedTo,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      houseId: houseId ?? this.houseId,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      isCompleted: isCompleted ?? this.isCompleted,
      addedBy: addedBy ?? this.addedBy,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      category: category ?? this.category,
      assignedTo: assignedTo ?? this.assignedTo,
    );
  }
}
