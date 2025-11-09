import 'package:flutter/material.dart';
import 'package:simpleapp/provider/quote_provider.dart';
import 'package:provider/provider.dart';
import 'screens/quote_builder_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QuoteProvider(),
      child: MaterialApp(
        title: 'Product Quote Builder',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
          cardTheme: const CardThemeData(
            elevation: 1,
            margin: EdgeInsets.symmetric(vertical: 8),
          ),
        ),
        home: const QuoteBuilderScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
