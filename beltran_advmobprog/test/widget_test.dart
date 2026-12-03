import 'package:beltran_advmobprog/providers/theme_provider.dart';
import 'package:beltran_advmobprog/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Settings switch updates the shared theme', (tester) async {
    final theme = ThemeProvider();
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: theme,
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );

    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isFalse);
    await tester.tap(find.text('Dark mode'));
    await tester.pumpAndSettle();
    expect(theme.isDark, isTrue);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isTrue);
  });
}
