import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';

void main() => runApp(MaterialApp(
  home: QuoteList(),
));

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  List<Quote> quotes = [
    Quote(text: 'Be yourself; everyone else is already taken', author: 'Oscar Wilde',createdAt: DateTime(1854,10,16),likes: 0),
    Quote(text: 'I have nothing to declare except my genius', author: 'Oscar Wilde',createdAt: DateTime(1882,1,3),likes: 0),
    Quote(text: 'The truth is rarely pure and never simple', author: 'Oscar Wilde',createdAt: DateTime(1895,2,14), likes: 0)
  ];

  Widget quoteTemplate(quote){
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

          SizedBox(height: 10,),


          Row(
            children: [
              IconButton(
                  onPressed: (){
                    setState(() {
                      quote.likes += 1;
                      print(quote.likes);
                    });
                  },
                  icon: Icon(Icons.thumb_up_sharp)),
              Text(
                quote.likes.toString(),
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800]
                ),
              ),
            ],
          )
        ],
      ),
    );
  }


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
          children: quotes.map((quote) => quoteTemplate(quote)).toList(),
        ),
      ),
    );
  }
}
