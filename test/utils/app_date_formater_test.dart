import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:led_panel/l10n/app_localizations_es.dart';
import 'package:led_panel/utils/app_date_formater.dart';

void main() {
  test('formats saved dates and localized missing and current dates', () async {
    await initializeDateFormatting();
    final es = AppLocalizationsEs();
    expect(AppDateFormater.compact(null, es), es.noDateAvailable);
    expect(AppDateFormater.compact(DateTime.now(), es), es.rightNow);
    expect(AppDateFormater.compact(DateTime(2001, 3, 9), es), '09/03/2001');
    expect(AppDateFormater.monthYear(DateTime(2001, 3, 9), es), 'marzo 2001');
  });
}
