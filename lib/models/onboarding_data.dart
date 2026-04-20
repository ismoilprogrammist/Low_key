import 'package:easy_localization/easy_localization.dart';

class OnboardingData {
  final String title;
  final String description;
  final String imagePath;

  OnboardingData({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

List<OnboardingData> get pages => [
  OnboardingData(
    title: 'onboarding_title_1'.tr(),
    description: 'onboarding_desc_1'.tr(),
    imagePath: "assets/images/onboarding-1.png",
  ),
  OnboardingData(
    title: 'onboarding_title_2'.tr(),
    description: 'onboarding_desc_2'.tr(),
    imagePath: "assets/images/onboarding-2.png",
  ),
  OnboardingData(
    title: 'onboarding_title_3'.tr(),
    description: 'onboarding_desc_3'.tr(),
    imagePath: "assets/images/onboarding-3.png",
  ),
];
