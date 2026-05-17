import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:takad/shared/style/Style%20Manager.dart';
import 'appcubit/app_cubit.dart';
import 'appcubit/app_states.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        bool isEng = cubit.isEnglish;

        return Directionality(
          textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
          child: Scaffold(
            backgroundColor: StyleManager.lightBg,
            appBar: AppBar(
              title: Text(
                cubit.getText("About Us"),
                style: StyleManager.getTextStyle(context: context, fontWeight: FontWeight.bold, color: StyleManager.darkGreen),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: StyleManager.darkGreen),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                children: [
                  // 1. لوجو التطبيق في المنتصف
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
                      ),
                      child: Image.asset('assets/logoo.png', height: 100),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // 2. اسم التطبيق وإصداره
                  Text(
                    cubit.getText("TA'AKAD"),
                    style: StyleManager.getTextStyle(context: context, fontSize: 24, fontWeight: FontWeight.w800, color: StyleManager.darkGreen),
                  ),
                  Text(
                    "${cubit.getText("Version")} 1.0.0",
                    style: StyleManager.getTextStyle(context: context, fontSize: 12, color: Colors.grey),
                  ),

                  const SizedBox(height: 40),

                  // 3. رسالة التطبيق (Our Mission)
                  _buildAboutSection(
                    context,
                    title: cubit.getText("Our Mission"),
                    content: cubit.getText("AboutContent"), // أضيفي النص في الماب عندك
                    icon: Icons.rocket_launch_rounded,
                  ),

                  const SizedBox(height: 20),

                  // 4. لماذا نحن؟ (Why Us?)
                  _buildAboutSection(
                    context,
                    title: cubit.getText("Why Ta'akad?"),
                    content: cubit.getText("WhyContent"),
                    icon: Icons.verified_user_rounded,
                  ),

                  const SizedBox(height: 40),

                  // 5. روابط التواصل الاجتماعي أو الموقع
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialIcon(Icons.language_rounded),
                      const SizedBox(width: 20),
                      _buildSocialIcon(Icons.email_rounded),
                      const SizedBox(width: 20),
                      _buildSocialIcon(Icons.share_rounded),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "© 2026 Ta'akad Team. All rights reserved.",
                    style: StyleManager.getTextStyle(context: context, fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ويدجت لبناء الأقسام (Mission / Vision)
  Widget _buildAboutSection(BuildContext context, {required String title, required String content, required IconData icon}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: StyleManager.primaryGreen, size: 24),
              const SizedBox(width: 10),
              Text(
                title,
                style: StyleManager.getTextStyle(context: context, fontSize: 16, fontWeight: FontWeight.bold, color: StyleManager.darkGreen),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: StyleManager.getTextStyle(context: context, fontSize: 14, color: Colors.grey, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: StyleManager.primaryGreen.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: StyleManager.primaryGreen, size: 22),
    );
  }
}