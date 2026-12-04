import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
  ];

  /// No description provided for @imageFraming.
  ///
  /// In en, this message translates to:
  /// **'Framing'**
  String get imageFraming;

  /// No description provided for @imageFramingHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap or drag the marker to choose the visible area.'**
  String get imageFramingHelp;

  /// No description provided for @imageZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get imageZoom;

  /// No description provided for @imageOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get imageOpacity;

  /// No description provided for @shareImageOnly.
  ///
  /// In en, this message translates to:
  /// **'Share image only'**
  String get shareImageOnly;

  /// No description provided for @sharePanel.
  ///
  /// In en, this message translates to:
  /// **'Share panel'**
  String get sharePanel;

  /// No description provided for @openFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Open panel in full screen'**
  String get openFullscreen;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'LED PANEL'**
  String get appName;

  /// No description provided for @customization.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMIZATION'**
  String get customization;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'HOME'**
  String get home;

  /// No description provided for @newConfig.
  ///
  /// In en, this message translates to:
  /// **'+ NEW'**
  String get newConfig;

  /// No description provided for @text.
  ///
  /// In en, this message translates to:
  /// **'TEXT'**
  String get text;

  /// No description provided for @anim.
  ///
  /// In en, this message translates to:
  /// **'ANIM'**
  String get anim;

  /// No description provided for @bg.
  ///
  /// In en, this message translates to:
  /// **'BG'**
  String get bg;

  /// No description provided for @leds.
  ///
  /// In en, this message translates to:
  /// **'LEDs'**
  String get leds;

  /// No description provided for @recents.
  ///
  /// In en, this message translates to:
  /// **'RECENTS'**
  String get recents;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'FAVORITES'**
  String get favorites;

  /// No description provided for @animation.
  ///
  /// In en, this message translates to:
  /// **'ANIMATION'**
  String get animation;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'BACKGROUND'**
  String get background;

  /// No description provided for @direction.
  ///
  /// In en, this message translates to:
  /// **'DIRECTION'**
  String get direction;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'COLOR'**
  String get color;

  /// No description provided for @selectColor.
  ///
  /// In en, this message translates to:
  /// **'Select color'**
  String get selectColor;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @typeYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Type your message...'**
  String get typeYourMessage;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'SIZE'**
  String get size;

  /// No description provided for @glow.
  ///
  /// In en, this message translates to:
  /// **'GLOW'**
  String get glow;

  /// No description provided for @ledsSize.
  ///
  /// In en, this message translates to:
  /// **'SIZE'**
  String get ledsSize;

  /// No description provided for @ledsSpacing.
  ///
  /// In en, this message translates to:
  /// **'SPACING'**
  String get ledsSpacing;

  /// No description provided for @ledsShape.
  ///
  /// In en, this message translates to:
  /// **'SHAPE'**
  String get ledsShape;

  /// No description provided for @tilt.
  ///
  /// In en, this message translates to:
  /// **'TILT'**
  String get tilt;

  /// No description provided for @characterDuration.
  ///
  /// In en, this message translates to:
  /// **'PER LETTER'**
  String get characterDuration;

  /// No description provided for @completionPause.
  ///
  /// In en, this message translates to:
  /// **'PAUSE'**
  String get completionPause;

  /// No description provided for @scrambleCharacters.
  ///
  /// In en, this message translates to:
  /// **'SYMBOLS'**
  String get scrambleCharacters;

  /// No description provided for @characterDurationNoise.
  ///
  /// In en, this message translates to:
  /// **'EXTRA DELAY'**
  String get characterDurationNoise;

  /// No description provided for @amplitude.
  ///
  /// In en, this message translates to:
  /// **'AMPLITUDE'**
  String get amplitude;

  /// No description provided for @waveFrequency.
  ///
  /// In en, this message translates to:
  /// **'FREQUENCY'**
  String get waveFrequency;

  /// No description provided for @phaseStep.
  ///
  /// In en, this message translates to:
  /// **'PHASE'**
  String get phaseStep;

  /// No description provided for @font.
  ///
  /// In en, this message translates to:
  /// **'FONT'**
  String get font;

  /// No description provided for @addStop.
  ///
  /// In en, this message translates to:
  /// **'Add stop'**
  String get addStop;

  /// No description provided for @stopPosition.
  ///
  /// In en, this message translates to:
  /// **'Stop position'**
  String get stopPosition;

  /// No description provided for @position.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get position;

  /// No description provided for @fromNetwork.
  ///
  /// In en, this message translates to:
  /// **'From network'**
  String get fromNetwork;

  /// No description provided for @pasteYourUrl.
  ///
  /// In en, this message translates to:
  /// **'Paste your URL...'**
  String get pasteYourUrl;

  /// No description provided for @locale.
  ///
  /// In en, this message translates to:
  /// **'Locale'**
  String get locale;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get language;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'SHARE APP'**
  String get shareApp;

  /// No description provided for @colorPalette.
  ///
  /// In en, this message translates to:
  /// **'COLOR PALETTE'**
  String get colorPalette;

  /// No description provided for @paletteClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get paletteClassic;

  /// No description provided for @paletteOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get paletteOcean;

  /// No description provided for @paletteNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon'**
  String get paletteNeon;

  /// No description provided for @paletteSamurai.
  ///
  /// In en, this message translates to:
  /// **'Eastern Samurai'**
  String get paletteSamurai;

  /// No description provided for @paletteAleax.
  ///
  /// In en, this message translates to:
  /// **'Aleax'**
  String get paletteAleax;

  /// No description provided for @paletteMichi.
  ///
  /// In en, this message translates to:
  /// **'Michi'**
  String get paletteMichi;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'THEME'**
  String get theme;

  /// No description provided for @lock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get lock;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @deleteConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Delete configuration'**
  String get deleteConfiguration;

  /// No description provided for @deleteConfigurationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this?\nThis action cannot be undone.'**
  String get deleteConfigurationMessage;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFromFavorites;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @emptyItems.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any items yet'**
  String get emptyItems;

  /// No description provided for @animationNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get animationNone;

  /// No description provided for @animationMarquee.
  ///
  /// In en, this message translates to:
  /// **'Marquee'**
  String get animationMarquee;

  /// No description provided for @animationTypewriter.
  ///
  /// In en, this message translates to:
  /// **'Typewriter'**
  String get animationTypewriter;

  /// No description provided for @animationWave.
  ///
  /// In en, this message translates to:
  /// **'Wave'**
  String get animationWave;

  /// No description provided for @animationScramble.
  ///
  /// In en, this message translates to:
  /// **'Scramble'**
  String get animationScramble;

  /// No description provided for @animationCrawl.
  ///
  /// In en, this message translates to:
  /// **'Crawl'**
  String get animationCrawl;

  /// No description provided for @backgroundSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get backgroundSolid;

  /// No description provided for @backgroundGradient.
  ///
  /// In en, this message translates to:
  /// **'Linear gradient'**
  String get backgroundGradient;

  /// No description provided for @backgroundRadialGradient.
  ///
  /// In en, this message translates to:
  /// **'Radial gradient'**
  String get backgroundRadialGradient;

  /// No description provided for @gradientRadius.
  ///
  /// In en, this message translates to:
  /// **'Radius'**
  String get gradientRadius;

  /// No description provided for @radialCenterHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap or drag to move the center.'**
  String get radialCenterHelp;

  /// No description provided for @backgroundImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get backgroundImage;

  /// No description provided for @directionToBottom.
  ///
  /// In en, this message translates to:
  /// **'To bottom'**
  String get directionToBottom;

  /// No description provided for @directionToTop.
  ///
  /// In en, this message translates to:
  /// **'To top'**
  String get directionToTop;

  /// No description provided for @directionLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get directionLeft;

  /// No description provided for @directionRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get directionRight;

  /// No description provided for @shapeCircle.
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get shapeCircle;

  /// No description provided for @shapeSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get shapeSquare;

  /// No description provided for @shapeDiamond.
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get shapeDiamond;

  /// No description provided for @shapeStar.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get shapeStar;

  /// No description provided for @shapeCross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get shapeCross;

  /// No description provided for @shapeHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get shapeHeart;

  /// No description provided for @localeSpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get localeSpanish;

  /// No description provided for @localeEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get localeEnglish;

  /// No description provided for @localePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get localePortuguese;

  /// No description provided for @localeFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get localeFrench;

  /// No description provided for @localeItalian.
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get localeItalian;

  /// No description provided for @localeGerman.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get localeGerman;

  /// No description provided for @noDateAvailable.
  ///
  /// In en, this message translates to:
  /// **'No date available'**
  String get noDateAvailable;

  /// No description provided for @rightNow.
  ///
  /// In en, this message translates to:
  /// **'Right now'**
  String get rightNow;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @pasteTheConfig.
  ///
  /// In en, this message translates to:
  /// **'Paste the config...'**
  String get pasteTheConfig;

  /// No description provided for @importError.
  ///
  /// In en, this message translates to:
  /// **'Import error'**
  String get importError;

  /// No description provided for @importConfig.
  ///
  /// In en, this message translates to:
  /// **'Import configuration'**
  String get importConfig;

  /// No description provided for @invalidValue.
  ///
  /// In en, this message translates to:
  /// **'Invalid value'**
  String get invalidValue;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'SPEED'**
  String get speed;

  /// No description provided for @fontSizeHelp.
  ///
  /// In en, this message translates to:
  /// **'Letter size relative to panel height.'**
  String get fontSizeHelp;

  /// No description provided for @glowHelp.
  ///
  /// In en, this message translates to:
  /// **'How far the glow spreads.'**
  String get glowHelp;

  /// No description provided for @ledColorHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the LED color.'**
  String get ledColorHelp;

  /// No description provided for @backgroundColorHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the color behind the text.'**
  String get backgroundColorHelp;

  /// No description provided for @ledSizeHelp.
  ///
  /// In en, this message translates to:
  /// **'LED cell size relative to panel height.'**
  String get ledSizeHelp;

  /// No description provided for @spacingHelp.
  ///
  /// In en, this message translates to:
  /// **'Space between LEDs.'**
  String get spacingHelp;

  /// No description provided for @widthSpeedHelp.
  ///
  /// In en, this message translates to:
  /// **'At 100 %/s the text moves one panel width per second.'**
  String get widthSpeedHelp;

  /// No description provided for @heightSpeedHelp.
  ///
  /// In en, this message translates to:
  /// **'At 100 %/s the text moves one panel height per second.'**
  String get heightSpeedHelp;

  /// No description provided for @letterTimeHelp.
  ///
  /// In en, this message translates to:
  /// **'Wait before the next letter appears.'**
  String get letterTimeHelp;

  /// No description provided for @pauseHelp.
  ///
  /// In en, this message translates to:
  /// **'How long the full message stays visible.'**
  String get pauseHelp;

  /// No description provided for @delayHelp.
  ///
  /// In en, this message translates to:
  /// **'Longest extra wait before a letter.'**
  String get delayHelp;

  /// No description provided for @symbolsHelp.
  ///
  /// In en, this message translates to:
  /// **'Symbols shown before the letters appear.'**
  String get symbolsHelp;

  /// No description provided for @amplitudeHelp.
  ///
  /// In en, this message translates to:
  /// **'How far the letters move up and down.'**
  String get amplitudeHelp;

  /// No description provided for @frequencyHelp.
  ///
  /// In en, this message translates to:
  /// **'Waves per second. Zero holds the wave still.'**
  String get frequencyHelp;

  /// No description provided for @phaseHelp.
  ///
  /// In en, this message translates to:
  /// **'How far each letter lags behind the previous one in the wave.'**
  String get phaseHelp;

  /// No description provided for @gradientAngleHelp.
  ///
  /// In en, this message translates to:
  /// **'Turn the gradient to change the direction of its colors.'**
  String get gradientAngleHelp;

  /// No description provided for @tiltHelp.
  ///
  /// In en, this message translates to:
  /// **'How far the text leans forward or back.'**
  String get tiltHelp;

  /// No description provided for @stopHelp.
  ///
  /// In en, this message translates to:
  /// **'Where this color sits along the gradient.'**
  String get stopHelp;

  /// No description provided for @animationHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose how the message appears or moves.'**
  String get animationHelp;

  /// No description provided for @backgroundHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose what appears behind the text.'**
  String get backgroundHelp;

  /// No description provided for @shapeHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the shape of each LED.'**
  String get shapeHelp;

  /// No description provided for @fontHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a style for the letters.'**
  String get fontHelp;

  /// No description provided for @directionHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose which way the text moves.'**
  String get directionHelp;

  /// No description provided for @messageHelp.
  ///
  /// In en, this message translates to:
  /// **'Write the message to show on the panel.'**
  String get messageHelp;

  /// No description provided for @textColorHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose the color of the letters.'**
  String get textColorHelp;

  /// No description provided for @gradientHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap a color to edit it or drag it to move it.'**
  String get gradientHelp;

  /// No description provided for @imageHelp.
  ///
  /// In en, this message translates to:
  /// **'Take a photo, pick an image or paste a link.'**
  String get imageHelp;

  /// No description provided for @urlHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste a direct link to an image.'**
  String get urlHelp;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
