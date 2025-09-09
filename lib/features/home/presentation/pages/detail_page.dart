import 'package:cyneox_test/features/home/data/models/app_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailPage extends StatelessWidget {
  final AppModel appModel;
  const DetailPage({super.key, required this.appModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: .3),
          ),
          child: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage('assets/images/space_bg.jpg'),
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Main content card
              Container(
                margin: const EdgeInsets.fromLTRB(25, 80, 25, 40),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                decoration: const BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 64),

                    // Stats section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatColumn(
                          '${appModel.totalReviews} REVIEWS',
                          appModel.rating.toString(),
                          '★★★★★',
                        ),
                        _buildStatColumn(
                          'AGE',
                          appModel.ageRating,
                          'Years Old',
                        ),
                        _buildStatColumn(
                          'CATEGORY',
                          '🛡️',
                          appModel.category.toUpperCase(),
                        ),
                        _buildStatColumn('DEVELOPER', '🎯', appModel.developer),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Description
                    Text(
                      appModel.longDescription ?? appModel.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Preview cards scrollable
                    SizedBox(
                      height: 170,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemCount: appModel.previewCards?.length ?? 0,
                        itemBuilder: (context, index) {
                          final card = appModel.previewCards![index];
                          return _buildPreviewCard(
                            title: card.title,
                            subtitle: card.subtitle,
                            buttonText: card.buttonText,
                            icon: card.icon != null
                                ? Icons
                                      .pets // 👈 you can map string → IconData
                                : null,
                          );
                        },
                      ),
                    ),

                    const Spacer(),

                    // Install button with ripple
                    InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () {
                        final url =
                            appModel.playStoreUrl ??
                            appModel.appStoreUrl; // choose available link
                        if (url != null) {
                          // launch store url
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC2626),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'Install Now',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Top banner with app icon + title
              Positioned(
                top: 55,
                left: 42,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Image.asset(
                        appModel.iconPath, // uses your asset icon
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appModel.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          appModel.description,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Stats builder
  Widget _buildStatColumn(String label, String value, String subtitle) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(color: Colors.white54, fontSize: 9),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Preview card widget
  Widget _buildPreviewCard({
    required String title,
    required String subtitle,
    String? buttonText,
    IconData? icon,
    Color color = const Color(0xFFE3F2FD),
  }) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black54, fontSize: 10),
                ),
              ],
            ),
          ),
          if (buttonText != null)
            Positioned(
              bottom: 8,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  buttonText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          if (icon != null)
            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: Colors.orange),
              ),
            ),
        ],
      ),
    );
  }
}
