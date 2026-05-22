import 'package:intl/intl.dart';

class Quote {
  String text;
  String author;
  DateTime createdAt;
  int likes;

  Quote({required this.text, required this.author, required this.createdAt, required this.likes});
}