import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/onboarding/domain/states/onboarding_state.dart';
import 'package:belgorod_shelter/src/onboarding/presentation/models/onboarding_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:swipe_to/swipe_to.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final loc = AppStrings.of(context);

  late final List<OnboardingSectionItem> _sections = [
    OnboardingSectionItem(
      imgUrl: AppAssets.png.onboarding1Img.path,
      title: loc.onboarding1Description,
    ),
    OnboardingSectionItem(
      imgUrl: AppAssets.png.onboarding2Img.path,
      title: loc.onboarding2Description,
    ),
    OnboardingSectionItem(
      imgUrl: AppAssets.png.onboarding3Img.path,
      title: loc.onboarding3Description,
    ),
    OnboardingSectionItem(
      imgUrl: AppAssets.png.onboarding4Img.path,
      title: loc.onboarding4Description,
    ),
  ];

  late final OnboardingState onboardingState = context.read();

  Widget _buildPins(int activeIndex) {
    final indexes = List<int>.generate(onboardingState.onboardingSize, (i) => i);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: indexes.map((i) => _buildPin(i == activeIndex)).toList(),
    );
  }

  Widget _buildPin([bool isActive = false]) {
    return Padding(
      padding: const EdgeInsets.only(right: 5),
      child: Container(
        height: 10,
        width: 10,
        decoration: BoxDecoration(
          color: isActive ? AppColors.blueColor : AppColors.greyColor2,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  // @override
  // void initState() {
  //   onboardingState.init();
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Observer(
            builder: (context) {
              final currentIndex = onboardingState.currentIndex;
              return Column(
                children: [
                  const SizedBox(height: 20),
                  SwipeTo(
                    onLeftSwipe: (details) {
                      onboardingState.nextIndex();
                    },
                    onRightSwipe: (details) {
                      onboardingState.prevIndex();
                    },
                    child: Image.asset(
                      _sections[currentIndex].imgUrl,
                      width: 350,
                      height: 550,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    _sections[currentIndex].title,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  Align(
                    alignment: Alignment.center,
                    child: _buildPins(currentIndex),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      context.router.navigate(const MainRoute());
                    },
                    behavior: HitTestBehavior.translucent,
                    child: Text(
                      loc.onboardingSkip,
                      style: const TextStyle(
                        color: AppColors.inactiveColor,
                        fontSize: 22,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
