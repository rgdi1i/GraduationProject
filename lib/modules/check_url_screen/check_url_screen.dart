import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart';
import '../../appcubit/app_states.dart';
import '../../settings/settings.dart';
import '../../shared/style/Style Manager.dart';
import '../result_screen/result_screen.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';

class StoreCheckScreen extends StatelessWidget {
  StoreCheckScreen({super.key});

  final urlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // استدعاء جلب البيانات فور بناء الشاشة لضمان توفرها في الإعدادات
    AppCubit.get(context).getUserData();

    return BlocProvider(
      create: (context) => CheckUrlCubit(),
      child: BlocConsumer<CheckUrlCubit, CheckUrlStates>(
        listener: (context, state) {
          if (state is CheckUrlSuccessState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AnalysisResultScreen(storeData: state.storeData),
              ),
            );
          }
          if (state is CheckUrlNotFoundState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Store not found"),
                backgroundColor: Colors.orange,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          var checkCubit = CheckUrlCubit.get(context);
          var appCubit = AppCubit.get(context);
          bool isEng = appCubit.isEnglish;

          // استخراج الاسم الأول للترحيب
          String fullUserName = appCubit.userData?['name'] ?? "";
          String firstName = fullUserName.split(' ').first;

          return Directionality(
            textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
            child: Scaffold(
              body: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white,
                      StyleManager.primaryGreen.withOpacity(0.08)
                    ],
                  ),
                ),
                child: SafeArea(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        children: [
                          // البار العلوي المحدث
                          _buildTopBar(context, isEng, appCubit),

                          const SizedBox(height: 10),
                          _buildLogo(context),

                          // رسالة الترحيب الذكية
                          if (firstName.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 15),
                              child: Text(
                                "${appCubit.getText("Welcome back")}, $firstName! 👋",
                                style: StyleManager.getTextStyle(
                                    context: context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: StyleManager.darkGreen.withOpacity(0.7)
                                ),
                              ),
                            ),

                          const SizedBox(height: 40),

                          // بطاقة الإدخال (Main Card)
                          _buildAnalyzeCard(context, appCubit, checkCubit, state, isEng),

                          const SizedBox(height: 40),
                          _buildFeaturesRow(context, appCubit),
                          const SizedBox(height: 40),
                        ],
                      ),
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

  // --- مكونات الواجهة (UI Components) ---

  Widget _buildTopBar(context, bool isEng, AppCubit appCubit) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(width: 40), // توازن بصري
        IconButton(
          onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen())
          ),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
              ],
            ),
            child: const Icon(Icons.settings_suggest_rounded, color: StyleManager.darkGreen, size: 26),
          ),
        ),
      ],
    );
  }

  Widget _buildLogo(context) {
    return Column(
      children: [
        // تأكد من إضافة الصورة في pubspec.yaml
        Image.asset('assets/logoo.png', height: 85, errorBuilder: (context, error, stackTrace) => const Icon(Icons.shield_outlined, size: 80, color: StyleManager.primaryGreen)),
        const SizedBox(height: 12),
        Text(
          "TA'AKAD",
          style: StyleManager.getTextStyle(
              context: context,
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: StyleManager.darkGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyzeCard(context, appCubit, checkCubit, state, isEng) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 40,
              offset: const Offset(0, 20)
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            appCubit.getText("Analyze Store"),
            style: StyleManager.getTextStyle(context: context, fontSize: 20, fontWeight: FontWeight.bold, color: StyleManager.darkGreen),
          ),
          const SizedBox(height: 8),
          Text(
            appCubit.getText("Enter the URL to verify authenticity"),
            style: StyleManager.getTextStyle(context: context, fontSize: 13, color: Colors.grey[600]!),
          ),
          const SizedBox(height: 30),

          TextField(
            controller: urlController,
            textAlign: isEng ? TextAlign.left : TextAlign.right,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: isEng ? "https://store-link.com" : "رابط المتجر هنا",
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
              prefixIcon: const Icon(Icons.search_rounded, color: StyleManager.primaryGreen),
              filled: true,
              fillColor: const Color(0xFFFBFBFB),
              contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(color: Colors.grey[100]!)
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: StyleManager.primaryGreen, width: 1.5)
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 60,
            child: state is CheckUrlLoadingState
                ? const Center(child: CircularProgressIndicator(color: StyleManager.primaryGreen))
                : ElevatedButton(
              onPressed: () {
                if (urlController.text.trim().isNotEmpty) {
                  checkCubit.verifyStore(urlController.text.trim());
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: StyleManager.primaryGreen,
                elevation: 8,
                shadowColor: StyleManager.primaryGreen.withOpacity(0.4),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              ),
              child: Text(
                appCubit.getText("START SCAN"),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white, letterSpacing: 1.1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesRow(context, appCubit) {
    return Row(
      children: [
        _buildFeatureCard(context, Icons.verified_user_rounded, appCubit.getText("Maroof"), StyleManager.primaryGreen),
        const SizedBox(width: 15),
        _buildFeatureCard(context, Icons.gpp_maybe_rounded, appCubit.getText("Reports"), Colors.orange),
        const SizedBox(width: 15),
        _buildFeatureCard(context, Icons.https_rounded, appCubit.getText("SSL"), Colors.blue),
      ],
    );
  }

  Widget _buildFeatureCard(BuildContext context, IconData icon, String title, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 10),
            Text(
                title,
                style: StyleManager.getTextStyle(context: context, fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black87)
            ),
          ],
        ),
      ),
    );
  }
}