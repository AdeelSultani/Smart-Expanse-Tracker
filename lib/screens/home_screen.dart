import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/provider/category_provider.dart';
import 'package:smart_expnase_tracker/widgets/custom_snackbar.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class HomeScreen extends StatelessWidget {
    HomeScreen({super.key});
  final categoryController = TextEditingController();
  String userid='';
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
      body: Center(
        child: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            userid=auth.currentUser!.uid.toString();
            print('only text widget build');
            if (auth.currentUser == null) {
              return CircularProgressIndicator();
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("ID: ${auth.currentUser!.uid}"),
                Text("Name: ${auth.currentUser!.name}"),
                Text("Email: ${auth.currentUser!.email}"),
                Text("Phone: ${auth.currentUser!.phone}"),
              ],
            );
          },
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
                                    userid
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
