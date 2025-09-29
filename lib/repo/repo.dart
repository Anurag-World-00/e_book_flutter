import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_book/models/AllBooksModel.dart';



import '../models/AllCategoryModel.dart';

class Repo {


  Future<List<AllBooksModel>> getAllBooks() async {
    final snapShot = await FirebaseFirestore.instance.collection("Books").get();

    return snapShot.docs.map((c) => AllBooksModel.fromMap(c.data())).toList();
  }

  Future<List<AllCategoryModel>> getAllCategory() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("BooksCategory")
        .get();
    return snapshot.docs
        .map((c) => AllCategoryModel.fromMap(c.data()))
        .toList();
  }
}
