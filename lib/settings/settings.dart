import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../about_us.dart';
import '../appcubit/app_cubit.dart';
import '../appcubit/app_states.dart';
import '../shared/style/Style Manager.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        bool isEng = cubit.isEnglish;

        // جلب البيانات من الماب الموجودة في الكوبيت
        // إذا كانت البيانات فارغة سيعرض "Loading..." أو "---"
        String userName = cubit.userData?['name'] ?? cubit.getText("Loading...");
        String userEmail = cubit.userData?['email'] ?? "---";

        return Directionality(
          textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
          child: Scaffold(
            backgroundColor: StyleManager.lightBg,
            appBar: AppBar(
              title: Text(
                cubit.getText("Settings"),
                style: StyleManager.getTextStyle(
                    context: context, fontWeight: FontWeight.bold, color: StyleManager.darkGreen),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(
                  isEng ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
                  color: StyleManager.darkGreen,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // قسم الحساب
                  _buildSectionTitle(context, cubit.getText("Account")),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: StyleManager.primaryGreen.withOpacity(0.1),
                          child: const Icon(Icons.person, color: StyleManager.primaryGreen, size: 30),
                        ),
                        const SizedBox(width: 15),
                        Expanded( // لتجنب حدوث مشكلة في المساحة إذا كان الاسم طويلاً
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                userName, // عرض الاسم الحقيقي
                                style: StyleManager.getTextStyle(
                                    context: context, fontWeight: FontWeight.bold, fontSize: 16),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                userEmail, // عرض الإيميل الحقيقي
                                style: StyleManager.getTextStyle(
                                    context: context, color: Colors.grey, fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.verified_user_rounded, color: StyleManager.primaryGreen, size: 20),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // قسم التفضيلات
                  _buildSectionTitle(context, cubit.getText("Preferences")),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.language_rounded, color: StyleManager.primaryGreen),
                          title: Text(
                            cubit.getText("Language"),
                            style: StyleManager.getTextStyle(context: context, fontSize: 14),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                isEng ? "English" : "العربية",
                                style: StyleManager.getTextStyle(context: context, color: Colors.grey, fontSize: 14),
                              ),
                              Icon(
                                isEng ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
                                size: 14,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                          onTap: () => _showLanguageDialog(context),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // قسم النظام
                  _buildSectionTitle(context, cubit.getText("System")),
                  _buildSettingsTile(
                    context,
                    Icons.info_outline,
                    cubit.getText("About Us"),
                    Colors.grey,
                        () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutUsScreen())),
                  ),
                  _buildSettingsTile(
                    context,
                    Icons.logout_rounded,
                    cubit.getText("Logout"),
                    Colors.redAccent,
                        () {
                      // استدعاء دالة تسجيل الخروج من الكوبيت
                      cubit.logout(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // --- Widgets المساعدة ---

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Text(
        title,
        style: StyleManager.getTextStyle(context: context, fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey),
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, IconData icon, String title, Color iconColor, VoidCallback onTap) {
    bool isEng = AppCubit.get(context).isEnglish;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(
          title,
          style: StyleManager.getTextStyle(context: context, fontSize: 14),
        ),
        trailing: Icon(
          isEng ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
          size: 14,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    var cubit = AppCubit.get(context);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                cubit.getText("Select Language"),
                style: StyleManager.getTextStyle(context: context, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 20),
              _languageOption(
                context,
                "العربية",
                !cubit.isEnglish,
                    () {
                  cubit.changeLanguage(language: false, context: context);
                  Navigator.pop(context);
                },
              ),
              const Divider(),
              _languageOption(
                context,
                "English",
                cubit.isEnglish,
                    () {
                  cubit.changeLanguage(language: true, context: context);
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _languageOption(BuildContext context, String label, bool isSelected, VoidCallback onTap) {
    return ListTile(
      title: Text(label, style: StyleManager.getTextStyle(context: context)),
      trailing: isSelected ? const Icon(Icons.check_circle, color: StyleManager.primaryGreen) : null,
      onTap: onTap,
    );
  }
}