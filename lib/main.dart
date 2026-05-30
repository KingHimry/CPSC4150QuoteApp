import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(
  home: QuoteList(),
));

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  List<String> categories = ['Inspirational', 'Humor', 'Motivational'];

  late List<Quote> quotes = [
    Quote(text: 'Be yourself; everyone else is already taken', author: 'Oscar Wilde',createdAt: DateTime(1854,10,16),category: categories[0], likes: 0),
    Quote(text: 'I have nothing to declare except my genius', author: 'Oscar Wilde',createdAt: DateTime(1882,1,3),category: categories[1], likes: 0),
    Quote(text: 'The truth is rarely pure and never simple', author: 'Oscar Wilde',createdAt: DateTime(1895,2,14), category: categories[2], likes: 0)
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          'Awesome Quotes',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: quotes.map((quote) => QuoteCard(
            quote: quote,
            delete: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Delete quote?'),
                  content: const Text('This cannot be undone.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                    ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
                  ],
                ),
              ) ?? false;

              if (ok) setState(() => quotes.remove(quote));

            }
          )).toList(),
        ),
      ),
    );
  }
}


