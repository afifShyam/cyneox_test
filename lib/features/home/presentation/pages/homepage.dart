import 'package:cyneox_test/features/home/data/models/app_model.dart';
import 'package:cyneox_test/features/home/presentation/bloc/cubit/apps_data_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          SizedBox.expand(
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(
                    'assets/images/digital_world_map.jpg',
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                const Expanded(child: ColoredBox(color: Colors.black)),
              ],
            ),
          ),

          // Foreground content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Bar
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .6),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.white60, size: 20),
                        SizedBox(width: 12),
                        Text(
                          'Enter search keywords here',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 132),

                  // Featured App Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: .1),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Cloud Services Icons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildCloudIcon(
                              'assets/images/amazon_cloud.png',
                              'Amazon\nWeb',
                              const Color(0xFFFF8C00),
                            ),
                            _buildCloudIcon(
                              'assets/icons/alibaba_cloud.svg',
                              'Alibaba\nCloud',
                              const Color(0xFFFF6B35),
                            ),
                            _buildCloudIcon(
                              'assets/icons/google_cloud.svg',
                              'Google\nCloud',
                              const Color(0xFF4285F4),
                            ),
                            _buildCloudIcon(
                              'assets/images/heroku_cloud.png',
                              'Heroku\nCloud',
                              const Color(0xFF6B46C1),
                            ),
                          ],
                        ),
                        Divider(color: Colors.white.withValues(alpha: .2)),
                        Row(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: const Color(0xFF8B4513),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.pets,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pet Universe',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: Color(0xFFFFA500),
                                        size: 18,
                                      ),
                                      Icon(
                                        Icons.star,
                                        color: Color(0xFFFFA500),
                                        size: 18,
                                      ),
                                      Icon(
                                        Icons.star,
                                        color: Color(0xFFFFA500),
                                        size: 18,
                                      ),
                                      Icon(
                                        Icons.star,
                                        color: Color(0xFFFFA500),
                                        size: 18,
                                      ),
                                      Icon(
                                        Icons.star,
                                        color: Color(0xFFFFA500),
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'One Stop Pets Solutions',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDC2626),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: const Text(
                                'Install',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Editor's Choice Section
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Editor's Choice",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white60,
                        size: 18,
                      ),
                    ],
                  ),
                  const Divider(color: Colors.redAccent),

                  const SizedBox(height: 20),

                  // Editor's Choice Apps
                  BlocBuilder<AppsDataCubit, AppsDataState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () => SizedBox.shrink(),
                        loaded: (apps) => SizedBox(
                          height: 230,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: apps.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 16),
                            itemBuilder: (context, index) {
                              final app = apps[index];
                              return _buildAppCard(context, app);
                            },
                          ),
                        ),
                        error: (error) => SizedBox.shrink(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Cloud Icon (handles PNG & SVG automatically)
  Widget _buildCloudIcon(String assetPath, String label, Color color) {
    final isSvg = assetPath.toLowerCase().endsWith('.svg');
    return Column(
      spacing: 8,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            // color: color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: isSvg
              ? SvgPicture.asset(
                  assetPath,
                  // colorFilter: const ColorFilter.mode(
                  //   Colors.white,
                  //   BlendMode.srcIn,
                  // ),
                  width: 28,
                  height: 28,
                )
              : Image.asset(assetPath, width: 28, height: 28),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  /// Editor App Card
  Widget _buildAppCard(BuildContext context, AppModel app) {
    return InkWell(
      onTap: () {
        context.push('/home/detail_page', extra: app);
      },
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(app.startGradient), Color(app.endGradient)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                // color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Image.asset(
                app.iconPath,
                // color: Colors.white,
                width: 28,
                height: 28,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  app.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  app.size,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  alignment: Alignment.center,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  fixedSize: const Size(100, 30),
                  padding: EdgeInsets.zero,
                ),
                child: const Text(
                  'Install',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
