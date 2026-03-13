import 'package:flutter/material.dart';

import 'core/core.dart';
import 'l10n/app_localizations.dart';
import 'services/services.dart';

class FitTrackApp extends StatelessWidget {
  const FitTrackApp({super.key, required this.service});

  final DailyRecordService service;

  @override
  Widget build(BuildContext context) {
    final router = createRouter(service: service);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('pt'),
    );
  }
}
