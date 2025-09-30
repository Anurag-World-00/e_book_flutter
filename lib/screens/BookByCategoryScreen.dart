import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewModels/ViewModel.dart';
import 'GetAllBooksScreen.dart';
import 'PdfViewerScreen.dart';

class BookByCategoryScreen extends StatefulWidget {
  final String categoryWise;

  const BookByCategoryScreen({super.key, required this.categoryWise});

  @override
  State<BookByCategoryScreen> createState() => _BookByCategoryScreenState();
}

class _BookByCategoryScreenState extends State<BookByCategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Books Screen"),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Consumer<ViewModel>(
          builder: (context, vm, child) {
            if (vm.isProgressing) {
              return Center(child: CircularProgressIndicator());
            } else if (vm.allBooks.isEmpty) {
              return const Center(child: Text("No book found"));
            } else {
              return ListView.builder(
                itemBuilder: (context, index) {
                  var categoryWiseList = vm.allBooks
                      .where((b) => b.category == widget.categoryWise)
                      .toList();
                  final books = categoryWiseList[index];

                  return CardFormat(
                    author: books.author,
                    name: books.name,
                    category: books.category,
                    image: books.imageUrl,
                    onClick: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return NetworkPDFScreen(url: books.url);
                          },
                        ),
                      );
                    },
                  );
                },
                itemCount: vm.allBooks
                    .where((b) => b.category == widget.categoryWise)
                    .toList()
                    .length,
              );
            }
          },
        ),
      ),
    );

  }
}
