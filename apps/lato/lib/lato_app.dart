import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:sleep_journal/design/app_glass.dart';

import 'journal.dart';
import 'journal_home.dart';
import 'lato_button.dart';
import 'lato_colors.dart';
import 'lato_layout.dart';
import 'lato_services.dart';
import 'pilot_controls.dart';

Future<void> runLato({
  LatoServices Function(LatoDatabase) createServices = LatoServices.local,
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  await LiquidGlassWidgets.initialize(warmUpMode: GlassWarmUpMode.never);
  runApp(LatoApp(createServices: createServices));
}

class LatoApp extends StatefulWidget {
  const LatoApp({
    this.database,
    this.openDatabase,
    this.createServices = LatoServices.local,
    super.key,
  }) : assert(database == null || openDatabase == null);

  final LatoDatabase? database;
  final LatoDatabase Function()? openDatabase;
  final LatoServices Function(LatoDatabase) createServices;

  @override
  State<LatoApp> createState() => _LatoAppState();
}

class _LatoAppState extends State<LatoApp> with WidgetsBindingObserver {
  LatoServices _open() => widget.createServices(
    widget.database ?? widget.openDatabase?.call() ?? LatoDatabase(),
  );
  late LatoServices services = _open();
  LatoJournal get journal => services.journal;
  LatoAppearance _appearance = LatoAppearance.system;
  late Future<void> _loadedAppearance;
  bool reopening = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadedAppearance = _restoreAppearance();
  }

  Future<void> _restoreAppearance() async {
    final source = services;
    try {
      final appearance = await PilotControls(source.journal).appearance;
      if (mounted && identical(source, services)) _applyAppearance(appearance);
    } catch (_) {
      // The journal's storage error screen handles a failed database open.
    }
  }

  Future<void> _changeAppearance(LatoAppearance appearance) async {
    await _loadedAppearance;
    if (!mounted) return;
    final source = services;
    await PilotControls(source.journal).setAppearance(appearance);
    if (mounted && identical(source, services)) _applyAppearance(appearance);
  }

  void _applyAppearance(LatoAppearance appearance) {
    if (_appearance != appearance) setState(() => _appearance = appearance);
    if (latoIsIOS) unawaited(_syncUIKitAppearance());
  }

  Future<void> _syncUIKitAppearance() async {
    try {
      await const MethodChannel('lato/appearance')
          .invokeMethod<void>('setMode', _appearance.name);
    } on MissingPluginException {
      // Flutter's widget harness has no native window.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && latoIsIOS) {
      unawaited(_syncUIKitAppearance());
    }
  }

  Future<void> _retryOpen() async {
    if (reopening || widget.database != null) return;
    reopening = true;
    final previous = services;
    try {
      // A failed directory/open Future belongs to this connection. Retry with a
      // new handle to the same file after unlock, including migration failures.
      await previous.journal.database.close();
    } catch (_) {
      // A connection that failed to open can also fail while closing.
    }
    if (!mounted) return;
    previous.dispose();
    setState(() {
      services = _open();
      reopening = false;
    });
    _loadedAppearance = _restoreAppearance();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    services.dispose();
    if (widget.database == null) unawaited(journal.database.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'LATO',
    debugShowCheckedModeBanner: false,
    locale: const Locale('ko'),
    supportedLocales: const [Locale('ko')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: _theme(Brightness.light),
    darkTheme: _theme(Brightness.dark),
    themeMode: switch (_appearance) {
      LatoAppearance.system => ThemeMode.system,
      LatoAppearance.light => ThemeMode.light,
      LatoAppearance.dark => ThemeMode.dark,
    },
    builder: (context, child) => LatoButton.wrap(AppGlassScope(child: child!)),
    home: JournalHome(
      key: ObjectKey(journal),
      journal: journal,
      appearance: _appearance,
      onAppearanceChanged: _changeAppearance,
      personalSettings: services.personalSettings,
      accountSettings: services.accountSettings,
      onOpenRetry: widget.database == null ? _retryOpen : null,
    ),
  );
}

ThemeData _theme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: const Color(0xFF6951BE),
        brightness: brightness,
      ).copyWith(
        primary: dark ? const Color(0xFFC6B3FF) : const Color(0xFF5C40AC),
        onPrimary: dark ? const Color(0xFF251550) : Colors.white,
        primaryContainer: dark
            ? const Color(0xFF3B305B)
            : const Color(0xFFEAE4FF),
        onPrimaryContainer: dark
            ? const Color(0xFFF2ECFF)
            : const Color(0xFF392572),
        surface: dark ? const Color(0xFF101018) : const Color(0xFFF4F3FA),
        surfaceContainerLowest: dark ? const Color(0xFF0B0B12) : Colors.white,
        surfaceContainerLow: dark
            ? const Color(0xFF181822)
            : const Color(0xFFFAF9FF),
        surfaceContainer: dark ? const Color(0xFF1E1D2A) : Colors.white,
        surfaceContainerHigh: dark
            ? const Color(0xFF2A2939)
            : const Color(0xFFEFEDF7),
        onSurface: dark ? const Color(0xFFF5F3FF) : const Color(0xFF211E33),
        onSurfaceVariant: dark
            ? const Color(0xFFBEBACF)
            : const Color(0xFF615D76),
        outlineVariant: dark
            ? const Color(0xFF3A394E)
            : const Color(0xFFDFDDEC),
      );
  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: scheme.surface,
    extensions: const [LatoColors.standard],
  );
  final text = base.textTheme;
  return base.copyWith(
    dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 0),
    textTheme: text.copyWith(
      headlineMedium: text.headlineMedium?.copyWith(
        fontSize: 31,
        letterSpacing: -.8,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: text.titleLarge?.copyWith(
        letterSpacing: -.45,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: text.titleMedium?.copyWith(
        fontSize: 17,
        letterSpacing: -.25,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: text.bodyLarge?.copyWith(
        fontSize: 17,
        letterSpacing: -.28,
        height: 1.36,
      ),
      bodyMedium: text.bodyMedium?.copyWith(
        fontSize: 15,
        letterSpacing: -.16,
        height: 1.42,
      ),
      labelLarge: text.labelLarge?.copyWith(
        letterSpacing: -.05,
        fontWeight: FontWeight.w600,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: base.scaffoldBackgroundColor,
      foregroundColor: scheme.onSurface,
      iconTheme: IconThemeData(color: scheme.primary),
      scrolledUnderElevation: 0,
      titleTextStyle: text.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        letterSpacing: -.4,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.onSurfaceVariant,
        ),
      ),
      backgroundColor: dark
          ? scheme.surfaceContainerLow
          : scheme.surfaceContainerLowest,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => text.labelMedium?.copyWith(
          fontSize: 12,
          letterSpacing: -.15,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.onSurfaceVariant,
        ),
      ),
    ),
    listTileTheme: ListTileThemeData(
      subtitleTextStyle: text.bodyMedium?.copyWith(
        color: scheme.onSurfaceVariant,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        textStyle: text.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: -.22,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 52),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
  );
}
