import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/widgets/custom_button.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class AddExpenseScreen extends StatelessWidget {
  AddExpenseScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  // Updated Controllers as per your fields
  TextEditingController amountController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  TextEditingController dateController = TextEditingController(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xff3AA89D),
        automaticallyImplyLeading: false,
        title: CustomText(
          text: 'Add Expense', // Corrected spelling from 'Expanse'
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView( // Added scroll to avoid overflow
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 400,
                height: 650,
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
                     Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 10),
                        child:Center(
                      child: Image.asset(
                  'assets/images/person.png',
              width: 150,
              height: 100,
                       ),
           ),
                      
                      ),
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // 1. Amount Field
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: amountController,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Amount',
                                prefixIcon: const Icon(Icons.money, color: Color(0xFF3AA89D)),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              keyboardType: TextInputType.number,
                              validator: (value) => (value == null || value.isEmpty) ? 'Enter amount' : null,
                            ),
                          ),
                          // 2. Category Field
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: categoryController,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Category',
                                prefixIcon: const Icon(Icons.category, color: Color(0xFF3AA89D)),
                                suffixIcon: const Icon(Icons.category, color: Color(0xFF3AA89D)),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              validator: (value) => (value == null || value.isEmpty) ? 'Select category' : null,
                            ),
                          ),
                          // 3. Date Field
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: dateController,
                              readOnly: true, // User type na kare, tap kare
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2101),
                                );
                                if (pickedDate != null) {
                                  dateController.text = "${pickedDate.toLocal()}".split(' ')[0];
                                }
                              },
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Date',
                                prefixIcon: const Icon(Icons.calendar_today, color: Color(0xFF3AA89D)),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                              validator: (value) => (value == null || value.isEmpty) ? 'Select date' : null,
                            ),
                          ),
                          // 4. Note Field
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              maxLines: 4,
                              controller: noteController,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Note (Optional)',
                                alignLabelWithHint: true,
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(bottom: 60),
                                  child: const Icon(Icons.note, color: Color(0xFF3AA89D)),
                                ),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Consumer<AuthProvider>(
                            builder: (context, auth, child) {
                              return auth.isLoading
                                  ? const CircularProgressIndicator(color: Colors.green)
                                  : CustomButton(
                                      title: 'Save Expense',
                                      callback: () async {
                                        if (_formKey.currentState!.validate()) {
                                          
                                          
                                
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