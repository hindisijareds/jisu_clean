import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/orders_provider.dart';
import 'providers/products_provider.dart';
import 'presentation/screens/intro_screen.dart';
import 'presentation/screens/startup_router_screen.dart';
import 'presentation/screens/app_shell.dart';
import 'presentation/screens/checkout_screen.dart';
import 'presentation/screens/product_details_screen.dart';
import 'presentation/screens/product_list_screen.dart';
import 'providers/auth_provider.dart';
import 'presentation/screens/auth_shell_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JisuCleanApp());
}

class JisuCleanApp extends StatelessWidget {
  const JisuCleanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        ChangeNotifierProvider(create: (_) => ProductsProvider()..loadProducts()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Jisu Clean',
        theme: AppTheme.light(),
        initialRoute: StartupRouterScreen.routeName,
        routes: {
          AuthShellScreen.routeName: (_) => const AuthShellScreen(),

          StartupRouterScreen.routeName: (_) => const StartupRouterScreen(),
          IntroScreen.routeName: (_) => const IntroScreen(),
          AppShell.routeName: (_) => const AppShell(),
          ProductListScreen.routeName: (_) => const ProductListScreen(),
          ProductDetailsScreen.routeName: (_) => const ProductDetailsScreen(),
          CheckoutScreen.routeName: (_) => const CheckoutScreen(),
        },
      ),
    );
  }
}
