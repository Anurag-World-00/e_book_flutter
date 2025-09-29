import 'package:e_book/models/AllBooksModel.dart';
import 'package:e_book/models/AllCategoryModel.dart';
import 'package:e_book/repo/repo.dart';
import 'package:flutter/cupertino.dart';


class ViewModel extends ChangeNotifier {
  final Repo repo = Repo();

  ViewModel() {

    getAllBooks();
    getAllCategories();
  }



  List<AllBooksModel> allBooks = [];
  bool isProgressing = false;

  List<AllCategoryModel> allCategory = [];
  bool isCircular = false;



  Future<void> getAllBooks() async {
    isProgressing = true;
    notifyListeners();

    allBooks = await repo.getAllBooks();

    isProgressing = false;
    notifyListeners();
  }

  Future<void> getAllCategories() async {
    isCircular = true;
    notifyListeners();

    allCategory = await repo.getAllCategory();
    isCircular = false;
    notifyListeners();
  }
}
