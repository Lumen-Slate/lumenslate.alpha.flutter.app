// Tarklo design system for Flutter.
//
// Source of truth: the Tarklo design system artifact (tokens.json). Colours,
// type and shape here mirror those tokens by name. Read the brand book there
// before adding new colours: every pen has one job.
//
//   cobalt   – the student's pen and the one action colour
//   coral    – the teacher's pen (feedback, marks, attention)
//   folio    – Folio, the teacher's AI (same values as cobalt)
//   marigold – Doodle, the student's AI, and the AI spark both share
//   mint     – the tick (done, present, correct)
//
// Bright pens (coral, marigold, mint) are FILLS with dark `on…` text on top;
// Folio, like cobalt, takes white `onFolio` text by day.
// For text or thin marks on paper use their `…Ink` versions.

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// All Tarklo colour tokens for one theme. Read them with `context.tk`.
@immutable
class TarkloColors extends ThemeExtension<TarkloColors> {
  const TarkloColors({
    required this.paper,
    required this.paperRaised,
    required this.paperSunk,
    required this.rule,
    required this.ruleStrong,
    required this.ink,
    required this.inkMuted,
    required this.cobalt,
    required this.cobaltStrong,
    required this.cobaltSoft,
    required this.onCobalt,
    required this.coral,
    required this.coralInk,
    required this.coralSoft,
    required this.onCoral,
    required this.marigold,
    required this.marigoldSoft,
    required this.marigoldInk,
    required this.onMarigold,
    required this.onMarigoldMuted,
    required this.folio,
    required this.folioSoft,
    required this.folioInk,
    required this.onFolio,
    required this.onFolioMuted,
    required this.mint,
    required this.mintInk,
    required this.mintSoft,
    required this.onMint,
    required this.danger,
    required this.dangerSoft,
  });

  final Color paper, paperRaised, paperSunk, rule, ruleStrong, ink, inkMuted;
  final Color cobalt, cobaltStrong, cobaltSoft, onCobalt;
  final Color coral, coralInk, coralSoft, onCoral;
  final Color marigold, marigoldSoft, marigoldInk, onMarigold, onMarigoldMuted;
  final Color folio, folioSoft, folioInk, onFolio, onFolioMuted;
  final Color mint, mintInk, mintSoft, onMint;
  final Color danger, dangerSoft;

  Color get focus => cobalt;

  /// Day theme.
  static const day = TarkloColors(
    paper: Tk.paper,
    paperRaised: Tk.paperRaised,
    paperSunk: Tk.paperSunk,
    rule: Tk.rule,
    ruleStrong: Tk.ruleStrong,
    ink: Tk.ink,
    inkMuted: Tk.inkMuted,
    cobalt: Tk.cobalt,
    cobaltStrong: Tk.cobaltStrong,
    cobaltSoft: Tk.cobaltSoft,
    onCobalt: Tk.onCobalt,
    coral: Tk.coral,
    coralInk: Tk.coralInk,
    coralSoft: Tk.coralSoft,
    onCoral: Tk.onCoral,
    marigold: Tk.marigold,
    marigoldSoft: Tk.marigoldSoft,
    marigoldInk: Tk.marigoldInk,
    onMarigold: Tk.onMarigold,
    onMarigoldMuted: Tk.onMarigoldMuted,
    folio: Tk.folio,
    folioSoft: Tk.folioSoft,
    folioInk: Tk.folioInk,
    onFolio: Tk.onFolio,
    onFolioMuted: Tk.onFolioMuted,
    mint: Tk.mint,
    mintInk: Tk.mintInk,
    mintSoft: Tk.mintSoft,
    onMint: Tk.onMint,
    danger: Tk.danger,
    dangerSoft: Tk.dangerSoft,
  );

  /// Evening theme: a warm charcoal desk; the pens lighten and fills take dark text.
  static const evening = TarkloColors(
    paper: Color(0xFF18171C),
    paperRaised: Color(0xFF222128),
    paperSunk: Color(0xFF121116),
    rule: Color(0xFF33313A),
    ruleStrong: Color(0xFF77737F),
    ink: Color(0xFFF5F0E6),
    inkMuted: Color(0xFFB0ACB8),
    cobalt: Color(0xFF7FA2FF),
    cobaltStrong: Color(0xFFA3BDFF),
    cobaltSoft: Color(0xFF232E52),
    onCobalt: Color(0xFF14131A),
    coral: Color(0xFFFF8A6E),
    coralInk: Color(0xFFFF9A80),
    coralSoft: Color(0xFF3F2420),
    onCoral: Color(0xFF14131A),
    marigold: Color(0xFFFFC447),
    marigoldSoft: Color(0xFF3D3015),
    marigoldInk: Color(0xFFFFD27A),
    onMarigold: Color(0xFF14131A),
    onMarigoldMuted: Color(0xFF4D3A0C),
    folio: Color(0xFF7FA2FF),
    folioSoft: Color(0xFF232E52),
    folioInk: Color(0xFFA3BDFF),
    onFolio: Color(0xFF14131A),
    onFolioMuted: Color(0xFF1E2B55),
    mint: Color(0xFF4AD6A2),
    mintInk: Color(0xFF5FE0B0),
    mintSoft: Color(0xFF163A2E),
    onMint: Color(0xFF14131A),
    danger: Color(0xFFFF7E8C),
    dangerSoft: Color(0xFF42202A),
  );

  @override
  TarkloColors copyWith() => this;

  @override
  TarkloColors lerp(ThemeExtension<TarkloColors>? other, double t) {
    if (other is! TarkloColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return TarkloColors(
      paper: l(paper, other.paper),
      paperRaised: l(paperRaised, other.paperRaised),
      paperSunk: l(paperSunk, other.paperSunk),
      rule: l(rule, other.rule),
      ruleStrong: l(ruleStrong, other.ruleStrong),
      ink: l(ink, other.ink),
      inkMuted: l(inkMuted, other.inkMuted),
      cobalt: l(cobalt, other.cobalt),
      cobaltStrong: l(cobaltStrong, other.cobaltStrong),
      cobaltSoft: l(cobaltSoft, other.cobaltSoft),
      onCobalt: l(onCobalt, other.onCobalt),
      coral: l(coral, other.coral),
      coralInk: l(coralInk, other.coralInk),
      coralSoft: l(coralSoft, other.coralSoft),
      onCoral: l(onCoral, other.onCoral),
      marigold: l(marigold, other.marigold),
      marigoldSoft: l(marigoldSoft, other.marigoldSoft),
      marigoldInk: l(marigoldInk, other.marigoldInk),
      onMarigold: l(onMarigold, other.onMarigold),
      onMarigoldMuted: l(onMarigoldMuted, other.onMarigoldMuted),
      folio: l(folio, other.folio),
      folioSoft: l(folioSoft, other.folioSoft),
      folioInk: l(folioInk, other.folioInk),
      onFolio: l(onFolio, other.onFolio),
      onFolioMuted: l(onFolioMuted, other.onFolioMuted),
      mint: l(mint, other.mint),
      mintInk: l(mintInk, other.mintInk),
      mintSoft: l(mintSoft, other.mintSoft),
      onMint: l(onMint, other.onMint),
      danger: l(danger, other.danger),
      dangerSoft: l(dangerSoft, other.dangerSoft),
    );
  }
}

/// Day-theme tokens as compile-time constants.
///
/// Use these only where a `const` is required or no BuildContext is at hand;
/// prefer `context.tk.<token>` so the Evening theme works.
abstract final class Tk {
  static const paper = Color(0xFFFFFBF3);
  static const paperRaised = Color(0xFFFFFFFF);
  static const paperSunk = Color(0xFFF6F0E4);
  static const rule = Color(0xFFECE4D3);
  static const ruleStrong = Color(0xFF8C8576);
  static const ink = Color(0xFF1D2033);
  static const inkMuted = Color(0xFF5A5E6E);
  static const cobalt = Color(0xFF2459E8);
  static const cobaltStrong = Color(0xFF1A47C4);
  static const cobaltSoft = Color(0xFFE5EDFF);
  static const onCobalt = Color(0xFFFFFFFF);
  static const coral = Color(0xFFFF6B4A);
  static const coralInk = Color(0xFFBE3A1D);
  static const coralSoft = Color(0xFFFFEBE4);
  static const onCoral = Color(0xFF1D2033);
  static const marigold = Color(0xFFFFB81F);
  static const marigoldSoft = Color(0xFFFFF1CC);
  static const marigoldInk = Color(0xFF8A5A00);
  static const onMarigold = Color(0xFF1D2033);
  static const onMarigoldMuted = Color(0xFF5C4400);
  static const folio = Color(0xFF2459E8);
  static const folioSoft = Color(0xFFE5EDFF);
  static const folioInk = Color(0xFF1A47C4);
  static const onFolio = Color(0xFFFFFFFF);
  static const onFolioMuted = Color(0xFFDCE6FF);
  static const mint = Color(0xFF22C08A);
  static const mintInk = Color(0xFF0A7350);
  static const mintSoft = Color(0xFFDDF6EC);
  static const onMint = Color(0xFF1D2033);
  static const danger = Color(0xFFC2283A);
  static const dangerSoft = Color(0xFFFDE3E6);
}

/// Spacing, radius and logo constants from the design system.
abstract final class TkSize {
  static const space1 = 4.0, space2 = 8.0, space3 = 12.0, space4 = 16.0;
  static const space5 = 24.0, space6 = 32.0, space7 = 48.0, space8 = 64.0;
  static const radiusXs = 4.0, radiusSm = 8.0, radiusMd = 12.0, radiusLg = 16.0, radiusPill = 999.0;
}

abstract final class TkAssets {
  static const lockup = 'assets/brand/tarklo-lockup.svg';
  static const lockupEvening = 'assets/brand/tarklo-lockup-evening.svg';
  static const mark = 'assets/brand/tarklo-mark.svg';
  static const markEvening = 'assets/brand/tarklo-mark-evening.svg';
  static const markInk = 'assets/brand/tarklo-mark-ink.svg';
  static const wordmark = 'assets/brand/tarklo-wordmark.svg';
  static const wordmarkEvening = 'assets/brand/tarklo-wordmark-evening.svg';
}

/// Zuro (teacher's AI) and Pilo (student's AI). Use the Evening variant on dark grounds.
abstract final class TkMascots {
  static String zuro(ZuroMood mood, {bool evening = false}) =>
      'assets/brand/mascots/zuro-${mood.name}${evening ? '-evening' : ''}.svg';
  static String pilo(PiloMood mood, {bool evening = false}) =>
      'assets/brand/mascots/pilo-${mood.name}${evening ? '-evening' : ''}.svg';
}

enum ZuroMood { ready, working, done }

enum PiloMood { hello, thinking, proud }

/// The three type families.
abstract final class TkType {
  /// Bricolage Grotesque – headlines, greetings and big numbers (700–800).
  static TextStyle display({double? fontSize, FontWeight fontWeight = FontWeight.w800, Color? color}) =>
      _script(GoogleFonts.bricolageGrotesque(fontSize: fontSize, fontWeight: fontWeight, color: color, letterSpacing: _track(fontSize)));

  /// Lexend – everything people read and operate.
  static TextStyle sans({double? fontSize, FontWeight? fontWeight, Color? color}) =>
      _script(GoogleFonts.lexend(fontSize: fontSize, fontWeight: fontWeight, color: color));

  /// Atkinson Hyperlegible Mono – variables, answers, marks, times, class codes.
  static TextStyle mono({double? fontSize, FontWeight fontWeight = FontWeight.w500, Color? color}) =>
      _script(GoogleFonts.atkinsonHyperlegibleMono(fontSize: fontSize, fontWeight: fontWeight, color: color));

  /// Hindi, Marathi and Tamil text falls back to a font that has its letters (none of the three
  /// families above do). English adds nothing. Read when a widget builds, so a screen that
  /// shows translated text picks it up when the language changes.
  static TextStyle _script(TextStyle s) => LocaleSettings.currentLocale.script(s);

  static double? _track(double? size) => size == null ? null : -(size * (size >= 40 ? 0.025 : 0.015));
}

extension TarkloContext on BuildContext {
  /// The current theme's Tarklo colour tokens.
  TarkloColors get tk => Theme.of(this).extension<TarkloColors>() ?? TarkloColors.day;
}

abstract final class TarkloTheme {
  static ThemeData get day => _build(TarkloColors.day, Brightness.light);
  static ThemeData get evening => _build(TarkloColors.evening, Brightness.dark);

  static ThemeData _build(TarkloColors c, Brightness b) {
    final scheme = ColorScheme(
      brightness: b,
      primary: c.cobalt,
      onPrimary: c.onCobalt,
      primaryContainer: c.cobaltSoft,
      onPrimaryContainer: c.ink,
      secondary: c.marigold,
      onSecondary: c.onMarigold,
      secondaryContainer: c.marigoldSoft,
      onSecondaryContainer: c.ink,
      tertiary: c.mintInk,
      onTertiary: b == Brightness.light ? Colors.white : c.onMint,
      tertiaryContainer: c.mintSoft,
      onTertiaryContainer: c.ink,
      error: c.danger,
      onError: b == Brightness.light ? Colors.white : c.onCobalt,
      errorContainer: c.dangerSoft,
      onErrorContainer: c.ink,
      surface: c.paper,
      onSurface: c.ink,
      onSurfaceVariant: c.inkMuted,
      surfaceDim: c.paperSunk,
      surfaceBright: c.paperRaised,
      surfaceContainerLowest: c.paperRaised,
      surfaceContainerLow: c.paperRaised,
      surfaceContainer: c.paperRaised,
      surfaceContainerHigh: c.paperSunk,
      surfaceContainerHighest: c.paperSunk,
      outline: c.ruleStrong,
      outlineVariant: c.rule,
      shadow: const Color(0xFF1D2033),
      scrim: const Color(0xFF000000),
      inverseSurface: c.ink,
      onInverseSurface: c.paper,
      inversePrimary: b == Brightness.light ? TarkloColors.evening.cobalt : TarkloColors.day.cobalt,
      surfaceTint: Colors.transparent,
    );

    TextStyle disp(double size, FontWeight w, double h) =>
        TkType.display(fontSize: size, fontWeight: w, color: c.ink).copyWith(height: h);
    TextStyle lx(double size, double h, FontWeight w, {double? ls}) =>
        GoogleFonts.lexend(fontSize: size, height: h, fontWeight: w, letterSpacing: ls, color: c.ink);
    final text = TextTheme(
      displayLarge: disp(64, FontWeight.w800, 1.0),
      displayMedium: disp(52, FontWeight.w800, 1.0),
      displaySmall: disp(44, FontWeight.w800, 48 / 44),
      headlineLarge: disp(36, FontWeight.w800, 40 / 36),
      headlineMedium: disp(30, FontWeight.w700, 34 / 30),
      headlineSmall: disp(26, FontWeight.w700, 30 / 26),
      titleLarge: disp(22, FontWeight.w700, 28 / 22),
      titleMedium: lx(18, 24 / 18, FontWeight.w600),
      titleSmall: lx(15, 20 / 15, FontWeight.w600),
      bodyLarge: lx(17, 28 / 17, FontWeight.w400),
      bodyMedium: lx(15, 24 / 15, FontWeight.w400),
      bodySmall: lx(12, 16 / 12, FontWeight.w400),
      labelLarge: lx(14, 20 / 14, FontWeight.w500),
      labelMedium: lx(12, 16 / 12, FontWeight.w500),
      labelSmall: lx(11, 16 / 11, FontWeight.w600, ls: 1.1),
    );

    const pill = StadiumBorder();
    RoundedRectangleBorder rr(double r, [BorderSide side = BorderSide.none]) =>
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(r), side: side);
    final buttonText = GoogleFonts.lexend(fontSize: 15, fontWeight: FontWeight.w500);
    const buttonPad = EdgeInsets.symmetric(horizontal: 20, vertical: 12);
    final focusSide = BorderSide(color: c.cobalt, width: 2);

    OutlineInputBorder field(Color color, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(TkSize.radiusSm),
      borderSide: BorderSide(color: color, width: w),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      extensions: [c],
      scaffoldBackgroundColor: c.paper,
      canvasColor: c.paper,
      textTheme: text,
      primaryTextTheme: text,
      fontFamily: GoogleFonts.lexend().fontFamily,
      // Letters Lexend lacks (Hindi, Marathi, Tamil) come from a font that has them.
      fontFamilyFallback: LocaleSettings.currentLocale.fontFallback,
      dividerColor: c.rule,
      splashFactory: InkSparkle.splashFactory,
      dividerTheme: DividerThemeData(color: c.rule, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: c.ink, size: 20),
      appBarTheme: AppBarTheme(
        backgroundColor: c.paper,
        foregroundColor: c.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TkType.display(fontSize: 24, fontWeight: FontWeight.w800, color: c.ink),
      ),
      cardTheme: CardThemeData(
        color: c.paperRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: rr(TkSize.radiusMd, BorderSide(color: c.rule)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.cobalt,
          foregroundColor: c.onCobalt,
          shape: pill,
          padding: buttonPad,
          textStyle: buttonText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.cobalt,
          foregroundColor: c.onCobalt,
          elevation: 0,
          shape: pill,
          padding: buttonPad,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.ink,
          backgroundColor: c.paperRaised,
          side: BorderSide(color: c.ruleStrong, width: 1.5),
          shape: pill,
          padding: buttonPad,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: c.cobalt, shape: pill, textStyle: buttonText),
      ),
      iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(foregroundColor: c.ink)),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.cobalt,
        foregroundColor: c.onCobalt,
        elevation: 2,
        shape: rr(TkSize.radiusLg),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.paperSunk,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: field(c.rule),
        enabledBorder: field(c.rule),
        focusedBorder: field(c.cobalt, 2),
        errorBorder: field(c.danger),
        focusedErrorBorder: field(c.danger, 2),
        labelStyle: GoogleFonts.lexend(color: c.inkMuted, fontWeight: FontWeight.w500),
        hintStyle: GoogleFonts.lexend(color: c.inkMuted),
        prefixIconColor: c.inkMuted,
        suffixIconColor: c.inkMuted,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.paperRaised,
        selectedColor: c.cobaltSoft,
        side: BorderSide(color: c.rule),
        shape: pill,
        labelStyle: GoogleFonts.lexend(fontSize: 13, fontWeight: FontWeight.w500, color: c.ink),
        checkmarkColor: c.cobalt,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.paperRaised,
        surfaceTintColor: Colors.transparent,
        shape: rr(TkSize.radiusLg),
        titleTextStyle: TkType.display(fontSize: 24, fontWeight: FontWeight.w700, color: c.ink),
        contentTextStyle: GoogleFonts.lexend(fontSize: 15, height: 1.6, color: c.ink),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.paperRaised,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(TkSize.radiusLg))),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: c.paperRaised,
        surfaceTintColor: Colors.transparent,
        shape: rr(TkSize.radiusMd, BorderSide(color: c.rule)),
        textStyle: GoogleFonts.lexend(fontSize: 14, color: c.ink),
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(c.paperRaised),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          shape: WidgetStatePropertyAll(rr(TkSize.radiusMd, BorderSide(color: c.rule))),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.ink,
        contentTextStyle: GoogleFonts.lexend(color: c.paper, fontSize: 14),
        actionTextColor: c.marigold,
        behavior: SnackBarBehavior.floating,
        shape: pill,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: c.ink, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
        textStyle: GoogleFonts.lexend(color: c.paper, fontSize: 12),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.cobalt,
        linearTrackColor: c.paperSunk,
        circularTrackColor: c.paperSunk,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: c.cobalt,
        unselectedLabelColor: c.inkMuted,
        indicatorColor: c.cobalt,
        dividerColor: c.rule,
        labelStyle: GoogleFonts.lexend(fontSize: 14, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.lexend(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: c.paperRaised,
        indicatorColor: c.cobalt,
        selectedIconTheme: IconThemeData(color: c.onCobalt),
        unselectedIconTheme: IconThemeData(color: c.inkMuted),
        selectedLabelTextStyle: GoogleFonts.lexend(color: c.cobalt, fontWeight: FontWeight.w600, fontSize: 13),
        unselectedLabelTextStyle: GoogleFonts.lexend(color: c.inkMuted, fontWeight: FontWeight.w500, fontSize: 13),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.paperRaised,
        surfaceTintColor: Colors.transparent,
        indicatorColor: c.cobaltSoft,
        labelTextStyle: WidgetStatePropertyAll(GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w500, color: c.ink)),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: c.inkMuted,
        textColor: c.ink,
        selectedColor: c.cobalt,
        selectedTileColor: c.cobaltSoft,
        shape: rr(TkSize.radiusSm),
      ),
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(color: c.ruleStrong, width: 1.5),
        shape: rr(TkSize.radiusXs),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.onCobalt : c.ruleStrong),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? c.cobalt : c.paperSunk),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: c.cobaltSoft,
          selectedForegroundColor: c.cobalt,
          side: BorderSide(color: c.rule),
          textStyle: GoogleFonts.lexend(fontWeight: FontWeight.w500),
        ),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: c.paperRaised,
        surfaceTintColor: Colors.transparent,
        shape: rr(TkSize.radiusLg),
      ),
      focusColor: focusSide.color.withValues(alpha: 0.12),
    );
  }
}
