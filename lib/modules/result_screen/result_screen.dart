import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart';
import '../../appcubit/app_states.dart';
import '../../shared/style/Style Manager.dart';
import '../add_review/add_review.dart';
import '../send_report/send_report.dart';
import '../users_reviews/users_reviews.dart';

class AnalysisResultScreen extends StatelessWidget {
  final Map<String, dynamic> storeData;

  const AnalysisResultScreen({super.key, required this.storeData});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        var appCubit = AppCubit.get(context);
        bool isEng = appCubit.isEnglish;

        String storeId = storeData['id'] ?? '';
        var maroof = storeData['maroof_data'] ?? {};
        String name = storeData['name'] ?? 'Unknown Store';
        String url = storeData['url'] ?? 'No URL';
        double trustScore = double.tryParse(storeData['trust_score']?.toString() ?? '0') ?? 0.0;
        bool isMaroof = maroof['is_registered'] ?? false;
        String maroofId = maroof['registration_id'] ?? 'N/A';
        var stats = storeData['complaints_stats'] ?? {};
        int totalComplaints = stats['total'] ?? 0;

        String riskLevel = trustScore >= 80 ? "Low Risk" : (trustScore >= 50 ? "Medium Risk" : "High Risk");
        Color riskColor = trustScore >= 80 ? StyleManager.primaryGreen : (trustScore >= 50 ? Colors.orange : Colors.red);

        return Directionality(
          textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
          child: Scaffold(
            backgroundColor: const Color(0xFFF4F7F6), // خلفية رمادية مخضرة خفيفة جداً
            appBar: AppBar(
              title: Text(appCubit.getText("Analysis Report"),
                  style: StyleManager.getTextStyle(context: context, fontWeight: FontWeight.w800, fontSize: 20, color: StyleManager.darkGreen)),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(isEng ? Icons.arrow_back_ios_new_rounded : Icons.arrow_forward_ios_rounded, color: StyleManager.darkGreen, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  // 1. بطاقة المتجر بتصميم أنيق
                  _buildHeaderCard(context, name, url),

                  const SizedBox(height: 25),

                  // 2. مؤشر الأمان الدائري أو المتطور
                  _buildSafetySection(context, appCubit, trustScore, riskLevel, riskColor),

                  const SizedBox(height: 25),

                  // 3. مربعات الحالة بتصميم Glassmorphism بسيط
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatusCard(
                          context: context,
                          title: appCubit.getText("Maroof Status"),
                          value: isMaroof ? appCubit.getText("Registered") : appCubit.getText("Not Found"),
                          desc: isMaroof ? "ID: $maroofId" : appCubit.getText("Unverified"),
                          icon: isMaroof ? Icons.verified_rounded : Icons.unpublished_rounded,
                          color: isMaroof ? StyleManager.primaryGreen : Colors.blueGrey,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _buildStatusCard(
                          context: context,
                          title: appCubit.getText("Complaints"),
                          value: "$totalComplaints ${appCubit.getText("Reports")}",
                          desc: appCubit.getText("Community data"),
                          icon: Icons.analytics_rounded,
                          color: totalComplaints > 5 ? Colors.redAccent : Colors.orangeAccent,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  // 4. قسم الأزرار التفاعلية
                  _buildEnhancedActionButtons(context, appCubit, storeId),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // --- البطاقة العلوية للمتجر ---
  Widget _buildHeaderCard(context, String name, String url) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.white.withOpacity(0.9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: StyleManager.primaryGreen.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.storefront_rounded, size: 45, color: StyleManager.primaryGreen),
          ),
          const SizedBox(height: 16),
          Text(name,
              textAlign: TextAlign.center,
              style: StyleManager.getTextStyle(context: context, fontSize: 24, fontWeight: FontWeight.w900, color: StyleManager.darkGreen)),
          const SizedBox(height: 6),
          Text(url, style: const TextStyle(fontSize: 14, color: Colors.blueAccent, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // --- مؤشر الأمان المطور ---
  Widget _buildSafetySection(context, appCubit, double score, String risk, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(appCubit.getText("Trust Score"), style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text("${score.toInt()}%", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: color)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Text(appCubit.getText(risk), style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Stack(
            children: [
              Container(
                height: 12,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(20)),
              ),
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                height: 12,
                width: (MediaQuery.of(context).size.width - 88) * (score / 100),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [color.withOpacity(0.6), color]),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- مربعات الحالة الصغيرة ---
  Widget _buildStatusCard({required BuildContext context, required String title, required String value, required String desc, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF2D3142))),
          const SizedBox(height: 2),
          Text(desc, style: const TextStyle(fontSize: 10, color: Colors.blueGrey)),
        ],
      ),
    );
  }

  // --- أزرار العمليات المطورة ---
  Widget _buildEnhancedActionButtons(BuildContext context, dynamic appCubit, String storeId) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _buildMainButton(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => UserReviewsScreen(storeId: storeId))),
                color: StyleManager.darkGreen,
                icon: Icons.reviews_rounded,
                label: appCubit.getText("READ REVIEWS"),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 1,
              child: _buildSecondaryButton(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AddReviewScreen(storeId: storeId))),
                icon: Icons.add_comment_rounded,
                label: appCubit.getText("Add"),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            if (storeId.isNotEmpty) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ReportStoreScreen(storeId: storeId)));
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.info_outline_rounded, color: Colors.redAccent, size: 18),
                const SizedBox(width: 8),
                Text(
                  appCubit.getText("Report a fraudulent activity"),
                  style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 14, decoration: TextDecoration.underline, decorationColor: Colors.redAccent.withOpacity(0.5)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMainButton({required VoidCallback onTap, required Color color, required IconData icon, required String label}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14, letterSpacing: 0.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton({required VoidCallback onTap, required IconData icon, required String label}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StyleManager.darkGreen.withOpacity(0.2), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: StyleManager.darkGreen, size: 20),
            Text(label, style: const TextStyle(color: StyleManager.darkGreen, fontWeight: FontWeight.bold, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}