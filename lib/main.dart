import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/constants/supabase_constants.dart';
import 'core/theme/clay_theme.dart'; // Import Clay Theme

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: SupabaseConstants.url,
    anonKey: SupabaseConstants.anonKey,
  );

  runApp(const ProviderScope(child: SmartCampusApp()));
}

class SmartCampusApp extends ConsumerWidget {
  const SmartCampusApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Smart Campus PU',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppClayTheme.baseColor,
        primaryColor: AppClayTheme.primaryColor,
        colorScheme: ColorScheme.fromSeed(seedColor: AppClayTheme.primaryColor, background: AppClayTheme.baseColor),
        useMaterial3: true,
        fontFamily: 'Poppins', // Assuming we might want a nice font, but using default for now or Google Fonts if added
        appBarTheme: const AppBarTheme(
          backgroundColor: AppClayTheme.baseColor,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(color: Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      routerConfig: router,
    );
  }
}
