import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/data/services/app_info_service.dart';
import 'package:movielog/screens/my/about_screen.dart';
import 'package:movielog/view_models/about_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('앱 정보와 TMDB 출처 정보를 표시한다', (tester) async {
    final viewModel = AboutViewModel(_FakeAppInfoService());
    await viewModel.load();
    addTearDown(viewModel.dispose);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: viewModel,
        child: const MaterialApp(home: AboutScreen()),
      ),
    );

    expect(find.text('앱 정보'), findsOneWidget);
    expect(find.text('MovieLog'), findsOneWidget);
    expect(find.text('버전 1.0.0 (1)'), findsOneWidget);
    expect(find.text('영화 정보 · TMDB'), findsOneWidget);
    expect(
      find.image(const AssetImage('assets/icons/app_icon.png')),
      findsOneWidget,
    );
    expect(
      find.image(const AssetImage('assets/logos/tmdb_logo.png')),
      findsOneWidget,
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('tmdb-info-card'))).height,
      174,
    );
    expect(find.text('오픈소스 라이선스'), findsOneWidget);
    expect(find.text('Manrope · Material Symbols'), findsOneWidget);
  });
}

class _FakeAppInfoService extends AppInfoService {
  @override
  Future<String> getVersionLabel() async => '1.0.0 (1)';
}
