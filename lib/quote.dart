import 'package:intl/intl.dart';

class Quote {
  final String text;
  final String author;
  final DateTime createdAt;
  final String category;
  int likes;

  Quote({
    required this.text,
    required this.author,
    DateTime? createdAt,
    required this.category,
    this.likes = 0,
  }) : createdAt = createdAt ?? DateTime.now();
}


