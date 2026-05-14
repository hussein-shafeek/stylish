import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/features/onboarding/data/models/onboarding_model.dart';
import 'package:stylish/l10n/generated/app_localizations.dart';

List<OnboardingModel> getOnboardingList(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return [
    OnboardingModel(
      image: AppAssets.onboardingChoose,
      title: l10n.onboardingTitle1,
      description: l10n.onboardingDesc1,
    ),
    OnboardingModel(
      image: AppAssets.onboardingDelivery,
      title: l10n.onboardingTitle2,
      description: l10n.onboardingDesc2,
    ),
    OnboardingModel(
      image: AppAssets.onboardingPayment,
      title: l10n.onboardingTitle3,
      description: l10n.onboardingDesc3,
    ),
  ];
}
