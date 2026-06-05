import 'package:ctoons/features/home/presentation/providers/search_hint_provider.dart';
import 'package:ctoons/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Ctoons extends StatelessWidget {
  const Ctoons({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => SearchHintProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
