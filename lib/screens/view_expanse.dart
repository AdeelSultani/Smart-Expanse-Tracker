import 'dart:io';
import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/models/expanse_model.dart';
import 'package:smart_expnase_tracker/widgets/custom_button.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class ViewExpanse extends StatelessWidget {
  final ExpenseModel? expenseModel;

  const ViewExpanse({super.key, required this.expenseModel});

  @override
  Widget build(BuildContext context) {
    final item = expenseModel;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back,color: Colors.white,)),
        centerTitle: true,
        backgroundColor: const Color(0xff3AA89D),
        title: CustomText(
          text: 'Expense Card',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15), // 🔥 FIX
            ),
            child: Container(
              width: double.infinity,
              height: 375,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xffA8DCD6),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  /// 🔥 IMAGE
                  item?.imagePath != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            File(item!.imagePath!),
                            height: 120,
                            width: 120,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Icon(Icons.image_not_supported, size: 80),

                  const SizedBox(height: 15),

                  /// 🔥 CATEGORY
                  Padding(
                    padding: const EdgeInsets.only(left: 50),
                    child: Row(
                      spacing: 20,
                      children: [
                        
                        const CustomText(
                          text: 'Category: ',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        Expanded(
                          child: CustomText(
                            text: item?.categoryName ?? "",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 🔥 AMOUNT
                  Padding(
                     padding: const EdgeInsets.only(left: 50),
                    child: Row(
                      spacing: 20,
                      children: [
                        const CustomText(
                          text: 'Amount: ',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: item?.amount.toString() ?? "",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 🔥 DATE
                  Padding(
                    padding: const EdgeInsets.only(left: 50),
                    child: Row(
                      spacing: 20,
                      children: [
                        const CustomText(
                          text: 'Date: ',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: item?.date ?? "",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 🔥 NOTE
                  Padding(
                    padding: const EdgeInsets.only(left: 50),
                    child: Row(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomText(
                          text: 'Note: ',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        Expanded(
                          child: CustomText(
                            text: item?.note ?? "",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Padding(
                     padding: const EdgeInsets.only(left: 50),
                    child: Row(
                      spacing: 40,
                      children: [
                        CustomButton(title: 'Delete', onPressed: (){}, width: 100, height: 40, borderRadius: 10,fontsize: 16,),
                         CustomButton(title: 'Update', onPressed: (){}, width: 100, height: 40, borderRadius: 10,fontsize: 16,),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}