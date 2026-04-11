import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/provider/category_provider.dart';
import 'package:smart_expnase_tracker/provider/expanse_provider.dart';
import 'package:smart_expnase_tracker/screens/view_expanse.dart';
import 'package:smart_expnase_tracker/widgets/custom_snackbar.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final categoryController = TextEditingController();
  late AuthProvider _authProvider;
  String userid = '';
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final auth = Provider.of<AuthProvider>(context, listen: false);

      final exp = Provider.of<ExpanseProvider>(context, listen: false);

      final user = auth.currentUser;

      if (user != null) {
        userid = user.uid;

        await exp.fetchExpenses(userid);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    print('Wholle Screen build');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff3AA89D),
        automaticallyImplyLeading: false,
        title: CustomText(
          text: 'Home',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Consumer<ExpanseProvider>(
                builder: (context, exp, child) {
                  if (exp.isLoading) {
                    return const CircularProgressIndicator();
                  }
        
                  return ListView.builder(
                    
                    itemCount: exp.expenses.length,
                    itemBuilder: (context, index) {
                      final item = exp.expenses[index];
        
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ViewExpanse(expenseModel: item),
                            ),
                          );
                        },
                        child: Container(
                           margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
  decoration: BoxDecoration(
    color: const Color(0xffA8DCD6),
    borderRadius: BorderRadius.circular(15),
  ),
                          child: ListTile(
                            title:CustomText(text:item.categoryName , fontSize: 18, fontWeight: FontWeight.bold,color: Colors.black,),
                            subtitle:CustomText(text:item.amount.toString() , fontSize: 16, fontWeight: FontWeight.normal,color: Colors.black,),
                            trailing: item.imagePath != null
                                ? Image.file(File(item.imagePath!))
                                : const Icon(Icons.image_not_supported),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff3AA89D),
        child: Icon(Icons.add, size: 30, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            backgroundColor: Color(0xff3AA89D),
            context: context,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                  left: 20,
                  right: 20,
                  top: 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      text: "Add New Category",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: categoryController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: "Enter category name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Consumer<CategoryProvider>(
                      builder: (context, provider, _) {
                        print('only this widger build');
                        return provider.isLoading
                            ? CircularProgressIndicator(color: Colors.white)
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Color(0xff3AA89D),
                                  minimumSize: Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () async {
                                  if (categoryController.text.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Enter category name"),
                                      ),
                                    );
                                    return;
                                  }

                                  await provider.addCategory(
                                    categoryController.text,
                                    userid,
                                  );

                                  if (provider.errorMsg == "success") {
                                    CustomSnackBar().showMessage(
                                      "Category Added",
                                      Colors.green,
                                      context,
                                    );
                                    categoryController.clear();
                                    Navigator.pop(context); // close BottomSheet
                                  } else {
                                    CustomSnackBar().showMessage(
                                      provider.errorMsg.toString(),
                                      Colors.red,
                                      context,
                                    );
                                    Navigator.pop(context);
                                  }
                                },
                                child: Text(
                                  "Add Category",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
