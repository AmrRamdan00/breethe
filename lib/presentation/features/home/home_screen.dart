import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/home/tabs/focus_screen.dart';
import 'package:breethe/presentation/features/home/tabs/relax_screen.dart';
import 'package:breethe/presentation/features/home/tabs/settings_screen.dart';
import 'package:breethe/presentation/features/home/tabs/study_screen.dart';
import 'package:breethe/presentation/features/home/widgets/activity_widget.dart';
import 'package:breethe/presentation/features/home/widgets/mode_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> screens = [
    HomeScreen(),
    RelaxScreen(),
    FocusScreen(),
    StudyScreen(),
    SettingsScreen(),
  ];

  List<String> screensBackground = [
    AppAssets.homeBg,
    AppAssets.relaxbg,
    AppAssets.focusbg,
    AppAssets.studybg,
    AppAssets.settingsbg,
  ];
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final time = DateFormat('h:mm').format(now);
    final amPm = DateFormat('a').format(now).toLowerCase();
    final formattedDate = DateFormat('d MMMM, y').format(now);

    return Stack(
      children: [
        Image.asset(
          AppAssets.homeBg,
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
        ),
        Positioned.fill(
          child: Container(color: Colors.black.withValues(alpha: 0.4)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: _PillNavBar(
            currentIndex: selectedIndex,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            items: const [
              _PillNavBarItem(label: 'Home', iconAsset: AppAssets.homeIcon),
              _PillNavBarItem(label: 'Timer', iconAsset: AppAssets.timerIcon),
              _PillNavBarItem(label: 'Sounds', iconAsset: AppAssets.soundsIcon),
              _PillNavBarItem(
                label: 'Settings',
                iconAsset: AppAssets.settingsIcon,
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 80),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Good Morning, ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'User',
                        style: TextStyle(
                          color: AppColors.orange,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        child: SvgPicture.asset(AppAssets.notificationIcon),
                        onTap: () {},
                      ),
                    ],
                  ),
                  Text(
                    formattedDate,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 60,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Poppins",
                        ),
                        children: [
                          TextSpan(text: time),
                          TextSpan(
                            text: ' $amPm',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 160),
                  ActivityWidget(),
                  const SizedBox(height: 49),
                  Text(
                    "Choose your mode",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ModeWidget(
                          modeName: "Focus",
                          subtitle: "Deep Work",
                          imagePath: AppAssets.focusMode,
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: ModeWidget(
                          modeName: "Relax",
                          subtitle: "Slow Down",
                          imagePath: AppAssets.relaxMode,
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: ModeWidget(
                          modeName: "Study",
                          subtitle: "Stay Sharpy",
                          imagePath: AppAssets.studyMode,
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25)
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PillNavBarItem {
  final String label;
  final String iconAsset;

  const _PillNavBarItem({required this.label, required this.iconAsset});
}

class _PillNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<_PillNavBarItem> items;

  const _PillNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.only(left: 18, right: 18, bottom: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(48),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.7),
            width: 1,
          ),
        ),
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = index == currentIndex;
            final color = isSelected ? AppColors.hyperBlue : Colors.white;

            return Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onTap(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        item.iconAsset,
                        height: 28,
                        width: 28,
                        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: color,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
