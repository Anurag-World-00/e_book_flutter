

import 'package:e_book/screens/GetAllBooksScreen.dart';
import 'package:e_book/viewModels/ViewModel.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'screens/AllCategoriesScreen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(ChangeNotifierProvider(create: (_) => ViewModel(), child: MyApp()));

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: Align(
                alignment: Alignment.center,
                child: Container(
                  color: Colors.white,
                  height: 60,
                  child: const TabBar(
                    indicatorColor: Colors.purple,
                    indicatorWeight: 4,
                    labelColor: Colors.purple,
                    unselectedLabelColor: Colors.grey,
                    tabs: [
                      Tab(icon: Icon(Icons.category), text: "All Category"),
                      Tab(icon: Icon(Icons.book), text: "All Books"),
                    ],
                  ),
                ),
              ),
            ),
          ),

          body: TabBarView(
            children: [
              AllCategoriesScreen(),
              GetAllBooksScreen(),
            ],
          ),
        ),
      ),
    );
  }
}


