import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_mobile_flutter/core/theme/app_theme.dart';

void main() {
  test('theme is configured', () {
    expect(AppTheme.light.colorScheme.primary.toARGB32(), isNonZero);
  });
}
