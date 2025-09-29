import 'package:e_book/screens/PdfViewerScreen.dart';
import 'package:e_book/viewModels/ViewModel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

class GetAllBooksScreen extends StatefulWidget {
  const GetAllBooksScreen({super.key});

  @override
  State<GetAllBooksScreen> createState() => _GetAllBooksScreenState();
}

class _GetAllBooksScreenState extends State<GetAllBooksScreen> {
  @override
  Widget build(BuildContext context) {
    return


      Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Consumer<ViewModel>(
          builder: (context, vm, child) {
            if (vm.isProgressing) {
              return Center(child: CircularProgressIndicator());
            } else if (vm.allBooks.isEmpty) {
              return const Center(child: Text("No books found"));
            } else {
              return ListView.builder(
                itemBuilder: (context, index) {
                  final books = vm.allBooks[index];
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
                itemCount: vm.allBooks.length,
              );
            }
          },
        ),
      ),
    );
  }
}

class CardFormat extends StatelessWidget {
  final String author;
  final String name;
  final String category;
  final VoidCallback onClick;
  final String image;

  const CardFormat({
    super.key,
    required this.author,
    required this.name,
    required this.category,
    required this.image,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return

      Padding(
      padding: const EdgeInsets.only(left: 5, right: 5),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onClick,

        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 5,
          color: Colors.white,
          child: SizedBox(
            width: double.infinity,
            height: 150,
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: Row(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.black,
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Image.network(image, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          name ?? "",
                          style: GoogleFonts.aDLaMDisplay(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w500, // optional
                          ),

                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Author :${author}" ?? "",
                          style: GoogleFonts.aDLaMDisplay(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w100, // optional
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Category :$category" ?? "",
                          style: GoogleFonts.aDLaMDisplay(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w100, // optional
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
