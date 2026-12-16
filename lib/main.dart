import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'views/terms_conditions_screen.dart';

import 'providers/news_provider.dart';
import 'providers/news_list_provider.dart';
import 'providers/map_page_provider.dart';

import 'services/api_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NewsProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => NewsListProvider(
            ApiService(),
          ),
        ),

        // ADD THIS
        ChangeNotifierProvider(
          create: (_) => MapPageProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'The PINN',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
        ),
        useMaterial3: true,
      ),
      home: const TermsConditionsScreen(),
    );
  }
}