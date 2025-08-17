import 'package:uuid/uuid.dart';

class Contact {
  final String id;
  final String name;
  final String phone;
  final bool isFavorite;
  final DateTime createdAt;

  Contact({
    String? id,
    required this.name,
    required this.phone,
    this.isFavorite = false,
    DateTime? createdAt,
  }) : id = id ?? const Uuid().v4(),
       createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'is_favorite': isFavorite,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      isFavorite: map['is_favorite'] as bool,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  Contact copyWith({
    String? id,
    String? name,
    String? phone,
    bool? isFavorite,
    DateTime? createdAt,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
