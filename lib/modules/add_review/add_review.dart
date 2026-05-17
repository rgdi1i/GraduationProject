import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart';
import '../../shared/style/Style Manager.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';

class AddReviewScreen extends StatelessWidget {
  final String storeId;
  final commentController = TextEditingController();
  final nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  AddReviewScreen({super.key, required this.storeId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddReviewCubit(),
      child: BlocConsumer<AddReviewCubit, AddReviewStates>(
        listener: (context, state) {
          var appCubit = AppCubit.get(context); // نحتاج الـ appCubit هنا للترجمة
          if (state is AddReviewSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(appCubit.getText("Thanks for your feedback!")), // ترجمة التنبيه
                backgroundColor: StyleManager.primaryGreen,
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          var cubit = AddReviewCubit.get(context);
          var appCubit = AppCubit.get(context);
          bool isEng = appCubit.isEnglish;

          return Directionality(
            textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
            child: Scaffold(
              backgroundColor: const Color(0xFFF8F9FA),
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                centerTitle: true,
                title: Text(
                  appCubit.getText("Rate Your Experience"), // ترجمة العنوان
                  style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                leading: IconButton(
                  icon: const Icon(Icons.close, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              body: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _buildSectionCard(
                          child: Column(
                            children: [
                              Text(
                                appCubit.getText("How would you rate it?"), // ترجمة السؤال
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey),
                              ),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(5, (index) {
                                  return GestureDetector(
                                    onTap: () => cubit.updateRating(index + 1.0),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      child: Icon(
                                        index < cubit.currentRating ? Icons.star_rounded : Icons.star_outline_rounded,
                                        color: index < cubit.currentRating ? Colors.amber : Colors.grey[300],
                                        size: 50,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              if (cubit.currentRating > 0)
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    _getRatingText(cubit.currentRating, appCubit), // تمرير الكوبيت للترجمة
                                    style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        _buildSectionCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel(appCubit.getText("Your Name")), // ترجمة العنوان الجانبي
                              _buildCustomField(
                                context: context,
                                controller: nameController,
                                hint: isEng ? "e.g. John Doe" : "مثال: أحمد محمد",
                                icon: Icons.person_outline,
                                appCubit: appCubit,
                              ),
                              const SizedBox(height: 20),
                              _buildLabel(appCubit.getText("Write your comment")), // ترجمة العنوان الجانبي
                              _buildCustomField(
                                context: context,
                                controller: commentController,
                                hint: isEng ? "Tell us more about your experience..." : "أخبرنا المزيد عن تجربتك...",
                                icon: Icons.chat_bubble_outline,
                                maxLines: 4,
                                appCubit: appCubit,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: StyleManager.darkGreen,
                              elevation: 5,
                              shadowColor: StyleManager.darkGreen.withOpacity(0.4),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            onPressed: state is AddReviewLoadingState
                                ? null
                                : () {
                              if (formKey.currentState!.validate()) {
                                cubit.submitReview(
                                  storeId: storeId,
                                  userName: nameController.text,
                                  comment: commentController.text,
                                );
                              }
                            },
                            child: state is AddReviewLoadingState
                                ? const CircularProgressIndicator(color: Colors.white)
                                : Text(
                              appCubit.getText("Post Review"), // ترجمة الزر
                              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- التعديلات في الـ Widgets المساعدة لدعم الترجمة ---

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: child,
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
    );
  }

  Widget _buildCustomField({
    required BuildContext context,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required AppCubit appCubit, // أضفنا الكوبيت هنا
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      // ترجمة رسالة الخطأ
      validator: (value) => value!.isEmpty ? appCubit.getText("This field is required") : null,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        prefixIcon: Icon(icon, color: StyleManager.primaryGreen, size: 20),
        filled: true,
        fillColor: const Color(0xFFFBFBFB),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[200]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: StyleManager.primaryGreen, width: 1.5),
        ),
      ),
    );
  }

  // تعديل الدالة لتستقبل الكوبيت وتجلب النص المترجم
  String _getRatingText(double rating, AppCubit appCubit) {
    if (rating == 5) return appCubit.getText("Excellent! 😍");
    if (rating >= 4) return appCubit.getText("Great! 😊");
    if (rating >= 3) return appCubit.getText("Good 🙂");
    if (rating >= 2) return appCubit.getText("Poor 😕");
    return appCubit.getText("Very Bad 😡");
  }
}