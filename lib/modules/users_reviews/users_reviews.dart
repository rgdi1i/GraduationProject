import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart';
import '../../shared/style/Style Manager.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';

class UserReviewsScreen extends StatelessWidget {
  final String storeId;
  const UserReviewsScreen({super.key, required this.storeId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // إنشاء الـ Cubit واستدعاء البيانات فوراً
      create: (context) => ReviewsCubit()..getStoreReviews(storeId),
      child: BlocConsumer<ReviewsCubit, ReviewsStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var reviewsCubit = ReviewsCubit.get(context);
          var appCubit = AppCubit.get(context);
          bool isEng = appCubit.isEnglish;

          return Directionality(
            textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
            child: Scaffold(
              backgroundColor: StyleManager.lightBg,
              appBar: AppBar(
                title: Text(appCubit.getText("User Reviews"),
                    style: StyleManager.getTextStyle(context: context, fontWeight: FontWeight.bold, color: StyleManager.darkGreen)),
                centerTitle: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: Icon(isEng ? Icons.arrow_back_ios : Icons.arrow_forward_ios, color: StyleManager.darkGreen),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              body: state is GetReviewsLoadingState
                  ? const Center(child: CircularProgressIndicator(color: StyleManager.primaryGreen))
                  : Column(
                children: [
                  _buildSummaryCard(context, appCubit, reviewsCubit.storeReviews),
                  Expanded(
                    child: reviewsCubit.storeReviews.isEmpty
                        ? Center(child: Text(appCubit.getText("No reviews yet")))
                        : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: reviewsCubit.storeReviews.length,
                      itemBuilder: (context, index) {
                        var data = reviewsCubit.storeReviews[index];
                        return _buildReviewCard(
                          context: context,
                          name: data['userName'] ?? 'User',
                          date: "منذ فترة", // يمكنك تحويل الـ Timestamp هنا
                          comment: data['comment'] ?? '',
                          rating: (data['rating'] ?? 0).toInt(),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- دوال بناء الواجهة (نفس التي طلبها المستخدم مع تحسين النجوم) ---

  Widget _buildSummaryCard(context, appCubit, List reviews) {
    double avg = reviews.isEmpty ? 0 : reviews.map((e) => (e['rating'] ?? 0)).reduce((a, b) => a + b) / reviews.length;

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Text(avg.toStringAsFixed(1), style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: StyleManager.darkGreen)),
              Text(appCubit.getText("out of 5"), style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          Container(width: 1, height: 50, color: Colors.grey[200]),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStars(avg.round()),
              const SizedBox(height: 5),
              Text("${appCubit.getText("Based on")} ${reviews.length} ${appCubit.getText("reviews")}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard({required BuildContext context, required String name, required String date, required String comment, required int rating}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: StyleManager.primaryGreen.withOpacity(0.1),
                    child: Text(name.isNotEmpty ? name[0] : "U", style: const TextStyle(color: StyleManager.primaryGreen)),
                  ),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(date, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  ]),
                ],
              ),
              _buildStars(rating),
            ],
          ),
          const SizedBox(height: 15),
          Text(comment, style: TextStyle(fontSize: 13, color: Colors.grey[700], height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildStars(int count) {
    return Row(
      children: List.generate(5, (index) => Icon(
        index < count ? Icons.star_rounded : Icons.star_outline_rounded,
        color: Colors.amber,
        size: 18,
      )),
    );
  }
}