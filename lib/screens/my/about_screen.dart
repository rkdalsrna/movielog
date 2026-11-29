import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../view_models/about_view_model.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('앱 정보', style: AppTextStyles.appBarTitle),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(27, 54, 27, 32),
          children: [
            _AppIdentity(versionLabel: versionLabel),
            const SizedBox(height: 30),
            const _TmdbCard(),
            const SizedBox(height: 29),
            const _OpenSourceSection(),
          ],
        ),
      ),
    );
  }
}

class _AppIdentity extends StatelessWidget {
  const _AppIdentity({required this.versionLabel});

  final String versionLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'assets/icons/app_icon.png',
          width: 52,
          fit: BoxFit.contain,
          semanticLabel: 'MovieLog 앱 아이콘',
        ),
        const SizedBox(height: 46),
        const Text('MovieLog', style: AppTextStyles.titleLarge),
        const SizedBox(height: 11),
        Text(
          '버전 $versionLabel',
          style: const TextStyle(
            color: AppColors.gray,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _TmdbCard extends StatelessWidget {
  const _TmdbCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('tmdb-info-card'),
      width: double.infinity,
      height: 174,
      padding: const EdgeInsets.fromLTRB(14, 15, 14, 14),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.statCardBorder),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '영화 정보 · TMDB',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Image.asset(
            'assets/logos/tmdb_logo.png',
            height: 15,
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
            semanticLabel: 'TMDB 로고',
          ),
          const SizedBox(height: 20),
          const Text(
            'This product uses the TMDB API\nbut is not endorsed or certified\nby TMDB.',
            style: TextStyle(
              color: AppColors.gray,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.75,
            ),
          ),
        ],
      ),
    );
  }
}

class _OpenSourceSection extends StatelessWidget {
  const _OpenSourceSection();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('오픈소스 라이선스', style: AppTextStyles.titleMedium),
        SizedBox(height: 15),
        Text(
          'Manrope · Material Symbols',
          style: TextStyle(color: AppColors.gray, fontSize: 13),
        ),
        SizedBox(height: 35),
        Text(
          '영화 데이터·이미지 출처를 확인합니다.',
          style: TextStyle(color: AppColors.gray, fontSize: 13),
        ),
      ],
    );
  }
}
