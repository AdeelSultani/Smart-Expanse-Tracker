

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/provider/category_provider.dart';
import 'package:smart_expnase_tracker/provider/expanse_provider.dart';
import 'package:smart_expnase_tracker/widgets/custom_button.dart';
import 'package:smart_expnase_tracker/widgets/custom_snackbar.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

import 'package:smart_expnase_tracker/provider/image_provider.dart';


class AddExpenseScreen extends StatefulWidget {
 const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController amountController = TextEditingController();

  TextEditingController categoryController = TextEditingController();

  TextEditingController noteController = TextEditingController();

  TextEditingController dateController = TextEditingController();

late AuthProvider _authProvider;
late CategoryProvider _catProvider;
String? userId;

@override
void initState() {
  super.initState();

  Future.microtask(() async {

    _authProvider = Provider.of<AuthProvider>(
      context,
      listen: false,
    );

    _catProvider = Provider.of<CategoryProvider>(
      context,
      listen: false,
    );

    userId = _authProvider.currentUser?.uid;

    if (userId != null) {
      await _catProvider.fetchCategoryNames(userId!);

      print("CATEGORIES: ${_catProvider.categories}");
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xff3AA89D),
        automaticallyImplyLeading: false,
        title: const CustomText(
          text: 'Add Expense',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 400,
                height: 750,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.white, Color(0xFF5FAFA7)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    Image.asset(
                      'assets/images/person.png',
                      width: 150,
                      height: 100,
                    ),

                    Form(
                      key: _formKey,
                      child: Column(
                        children: [

                          // ================= AMOUNT =================
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: amountController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Amount',
                                prefixIcon: const Icon(Icons.money),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              validator: (value) =>
                                  value!.isEmpty ? 'Enter amount' : null,
                            ),
                          ),
Padding(
  padding: const EdgeInsets.all(8),
  child: Consumer<CategoryProvider>(
    builder: (context, provider, child) {
      
      if (provider.isLoading && provider.categories.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return DropdownButtonFormField<String>(
        value: categoryController.text.isEmpty
            ? null
            : categoryController.text,

        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          labelText: 'Category',
          prefixIcon: const Icon(Icons.category),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        items: provider.categories.map((cat) {
          return DropdownMenuItem<String>(
            value: cat,
            child: Text(cat),
          );
        }).toList(),

        onChanged: (value) {
          categoryController.text = value!;
        },

        validator: (value) =>
            value == null || value.isEmpty
                ? 'Select category'
                : null,
      );
    },
  ),
),
                          // ================= DATE =================
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: dateController,
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate =
                                    await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2101),
                                );

                                if (pickedDate != null) {
                                  dateController.text =
                                      pickedDate.toString().split(" ")[0];
                                }
                              },
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Date',
                                prefixIcon:
                                    const Icon(Icons.calendar_today),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              validator: (value) =>
                                  value!.isEmpty ? 'Select date' : null,
                            ),
                          ),

                          // ================= NOTE =================
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: noteController,
                              maxLines: 3,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                label: Padding(
                                  padding: const EdgeInsets.only(bottom: 45),
                                  child: Text('Note'),
                                ),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 30),
                                    child: const Icon(Icons.note),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          // ================= IMAGE PICKER =================
                          Consumer<ImageProviderModel>(
                            builder: (context, imgProvider, child) {
                              return Column(
                                children: [
                                  // Preview
                                  imgProvider.selectedImage != null
                                      ? Image.file(
                                          imgProvider.selectedImage!,
                                          height: 100,
                                          width: 100,
                                          fit: BoxFit.cover,
                                        )
                                      : const SizedBox(),

                                  const SizedBox(height: 10),

                                  // Pick Button
                                  ElevatedButton.icon(
                                    
                                    onPressed: () {
                                      imgProvider.pickAndSaveImage();
                                    },
                                    
                                    icon: const Icon(Icons.image),
                                    label: const Text("Pick Image",style: TextStyle(fontSize: 16),),
                                     style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF3AA89D), 
    foregroundColor: Colors.white,           
  ),
                                  ),

                                ],
                              );
                            },
                          ),

                          const SizedBox(height: 20),

                          // ================= SAVE BUTTON =================
    Consumer<ExpanseProvider>(
  builder: (context, exp, child) {
    return exp.isLoading
        ? const CircularProgressIndicator()
        : CustomButton(
            title: 'Save Expense',
            onPressed: () async {

              final imageProvider =
                  Provider.of<ImageProviderModel>(context, listen: false);

              double amount =
                  double.parse(amountController.text);

              String categoryname = categoryController.text;
              String date = dateController.text;
              String note = noteController.text;

              bool result = await exp.addExpanse(
                userId!,
                amount,
                categoryname,
                note,
                date,
                imageProvider.imagePath,
              );

              if (result) {
                CustomSnackBar().showMessage(
                  "Expense Saved Successfully",
                  Colors.green,
                  context,
                );

                amountController.clear();
                categoryController.clear();
                noteController.clear();
                dateController.clear();
              } else {
                CustomSnackBar().showMessage(
                  exp.errorMsg ?? "Something went wrong",
                  Colors.red,
                  context,
                );
              }
            },
            width: 250,
            height: 50,
            borderRadius: 30,
            fontsize: 20,
          );
  },
),
                          const SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}