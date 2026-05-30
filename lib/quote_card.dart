import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';

class QuoteCard extends StatelessWidget {

  final Quote quote;
  final VoidCallback delete;
  QuoteCard({required this.quote, required this.delete });


  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsetsGeometry.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: <Widget>[
          Text(
            quote.text,
            style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600]
            ),
          ),

          SizedBox(height: 6),

          Text(
            quote.author,
            style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800]
            ),
          ),

          SizedBox(height: 10,),

          Text(
            DateFormat('MMM d, yyyy').format(quote.createdAt),
            style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800]
            ),
          ),

          SizedBox(height: 8,),
          Text(
            'Category: ${quote.category}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[900]
            ),
          ),
          TextButton.icon(
            onPressed: delete,
              label: Text('delete quote'),
              icon: Icon(Icons.delete),
              )



        ],
      ),
    );
  }
}