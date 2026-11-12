import 'dart:ui';

/// Enum representing the supported locales for the application.
enum LocaleEnum {
  /// Spanish locale
  es(countryCode: 'ES', locale: Locale('es'), label: 'Español'),

  /// English locale
  en(countryCode: 'GB', locale: Locale('en'), label: 'English'),

  /// Portuguese locale
  pt(countryCode: 'PT', locale: Locale('pt'), label: 'Português'),

  /// France locale
  fr(countryCode: 'FR', locale: Locale('fr'), label: 'Français'),

  /// German locale
  de(countryCode: 'DE', locale: Locale('de'), label: 'Deutsch'),

  /// Italian locale
  it(countryCode: 'IT', locale: Locale('it'), label: 'Italiano');

  const LocaleEnum({
    required this.locale,
    required this.label,
    required this.countryCode,
  });

  /// Representative country for display only; does not regionalize the locale.
  final String countryCode;

  /// Unicode regional indicators forming the representative country's flag.
  String get flagEmoji => String.fromCharCodes(
    countryCode.codeUnits.map((code) => code + 0x1F1E6 - 0x41),
  );

  /// The [Locale] object representing the locale.
  final Locale locale;

  /// The human-readable label for the locale, used in the UI.
  final String label;
}
