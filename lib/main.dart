import 'package:flutter/material.dart';

void main() {
  runApp(const BookCatalog());
}
class BookCatalog extends StatelessWidget {
  const BookCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Catalog',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const BookList(),
    );
  }
}
class BookList extends StatelessWidget {
  const BookList({super.key});
  
  final List<Map<String, String>> books = const [
    {'title': 'To Kill a Mockingbird', 'author': 'Harper Lee'},
    {'title': '1984', 'author': 'George Orwell'},
    {'title': 'The Little Prince', 'author': 'Antoine de Saint-Exupery'},
    {'title': 'Moby Dick', 'author': 'Herman Melville'},
  ];

  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Books'),
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          final title = book['title']!;
          final author = book['author']!;

          return ListTile(
            leading: const Icon(Icons.book),
            title: Text(title),
            subtitle: Text(author),
            trailing: TextButton(
              child: const Text('Read'),
              onPressed: () {
                showSnackBar(context, 'Now reading $title by $author.');
              },
            ),
            onTap: () {
              showSnackBar(context, 'You opened $title by $author.');
            },
          );
        },
        ),
    );
  }
 }




