import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <<< WAJIB!
import 'package:fruit_shop/screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'utils/app_colors.dart';
import 'screens/cart_screen.dart';

// Impor Cart Provider
import 'providers/cart_provider.dart';

// Fungsi helper untuk membuat MaterialColor dari satu warna kustom
MaterialColor createMaterialColor(Color color) {
  List strengths = <double>[.05];
  Map<int, Color> swatch = {};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }
  for (var strength in strengths) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((ds < 0 ? r : (255 - r)) * ds).round(),
      g + ((ds < 0 ? g : (255 - g)) * ds).round(),
      b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      1,
    );
  }
  return MaterialColor(color.value, swatch);
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => CartProvider())],
      child: MaterialApp(
        title: 'Fruit Shop', // Diubah menjadi 'Fruit Shop'
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: createMaterialColor(AppColors.primaryDarkGreen),
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),

        initialRoute: '/login',
        routes: {
          '/home': (context) => const HomeScreen(),
          '/login': (context) => const LoginScreen(),
          '/cart': (context) => const CartScreen(),
        },
      ),
    );
  }
}
