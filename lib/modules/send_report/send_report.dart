import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../appcubit/app_cubit.dart';
import '../../shared/style/Style Manager.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';

class ReportStoreScreen extends StatefulWidget {
  final String storeId;
  const ReportStoreScreen({super.key, required this.storeId});

  @override
  State<ReportStoreScreen> createState() => _ReportStoreScreenState();
}

class _ReportStoreScreenState extends State<ReportStoreScreen> {
  String? _selectedIssue;
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // إنشاء الـ Cubit الخاص بالتقارير
      create: (context) => ReportCubit(),
      child: BlocConsumer<ReportCubit, ReportStates>(
        listener: (context, state) {
          if (state is ReportSuccessState) {
            // ملاحظة: لا حاجة لاستدعاء دالة زيادة العداد هنا يدوياً
            // لأننا أضفناها داخل دالة submitComplaint في الـ Cubit لضمان التزامن

            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                  content: Text(AppCubit.get(context).getText("Complaint submitted successfully")),
                  backgroundColor: Colors.green
              ),
            );
            Navigator.pop(context); // العودة للشاشة السابقة
          }

          if (state is ReportErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text("Error: ${state.error}"),
                  backgroundColor: Colors.red
              ),
            );
          }
        },
        builder: (context, state) {
          // Cubit التطبيق العام (للغة والتنسيق)
          var cubit = AppCubit.get(context);
          // Cubit الشكاوى (للإرسال)
          var reportCubit = ReportCubit.get(context);
          bool isEng = cubit.isEnglish;

          final List<String> _issues = [
            cubit.getText("Fraud / Scam"),
            cubit.getText("Did not receive product"),
            cubit.getText("Poor product quality"),
            cubit.getText("Customer service issues"),
            cubit.getText("Other")
          ];

          return Directionality(
            textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
            child: Scaffold(
              backgroundColor: StyleManager.lightBg,
              appBar: AppBar(
                title: Text(
                    cubit.getText("File a Complaint"),
                    style: StyleManager.getTextStyle(
                        context: context,
                        fontWeight: FontWeight.bold,
                        color: StyleManager.darkGreen,
                        fontSize: 18
                    )
                ),
                centerTitle: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.close, color: StyleManager.darkGreen),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAlertBox(cubit, context),
                    const SizedBox(height: 30),

                    Text(
                        cubit.getText("What's the issue?"),
                        style: StyleManager.getTextStyle(
                            context: context,
                            fontWeight: FontWeight.bold,
                            color: StyleManager.darkGreen
                        )
                    ),
                    const SizedBox(height: 15),
                    _buildDropdown(_issues, cubit, context),

                    const SizedBox(height: 25),

                    Text(
                        cubit.getText("Description"),
                        style: StyleManager.getTextStyle(
                            context: context,
                            fontWeight: FontWeight.bold,
                            color: StyleManager.darkGreen
                        )
                    ),
                    const SizedBox(height: 15),
                    _buildDescriptionField(isEng, cubit, context),

                    const SizedBox(height: 40),

                    // زر الإرسال
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: state is ReportLoadingState
                          ? const Center(child: CircularProgressIndicator(color: StyleManager.dangerRed))
                          : ElevatedButton(
                        onPressed: () {
                          if (_selectedIssue != null && descriptionController.text.isNotEmpty) {
                            // إرسال البيانات للـ Cubit
                            reportCubit.submitComplaint(
                              issueType: _selectedIssue!,
                              description: descriptionController.text,
                              uId: FirebaseAuth.instance.currentUser?.uid ?? "anonymous",
                              storeId: widget.storeId, // تمرير الـ ID المستلم
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Please fill all fields")));
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: StyleManager.dangerRed,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: Text(
                            cubit.getText("SUBMIT COMPLAINT"),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- Widgets البنائية ---

  Widget _buildAlertBox(AppCubit cubit, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: StyleManager.dangerRed.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15)
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: StyleManager.dangerRed, size: 20),
          const SizedBox(width: 10),
          Expanded(
              child: Text(
                  cubit.getText("ComplaintAlert"),
                  style: StyleManager.getTextStyle(
                      context: context,
                      fontSize: 12,
                      color: StyleManager.dangerRed,
                      fontWeight: FontWeight.w500
                  )
              )
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(List<String> issues, AppCubit cubit, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedIssue,
          hint: Text(cubit.getText("Select issue type"), style: const TextStyle(fontSize: 14, color: Colors.grey)),
          isExpanded: true,
          items: issues.map((String value) => DropdownMenuItem(value: value, child: Text(value))).toList(),
          onChanged: (v) => setState(() => _selectedIssue = v),
        ),
      ),
    );
  }

  Widget _buildDescriptionField(bool isEng, AppCubit cubit, BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: TextField(
        controller: descriptionController,
        maxLines: 5,
        textAlign: isEng ? TextAlign.left : TextAlign.right,
        decoration: InputDecoration(
          hintText: cubit.getText("DescriptionHint"),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }
}