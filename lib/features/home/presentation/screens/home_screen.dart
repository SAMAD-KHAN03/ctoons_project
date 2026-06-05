import 'package:ctoons/features/home/presentation/theme/app_color.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    "Ctoons",
                    style: TextStyle(
                      fontFamily: "Malam Poek",
                      fontSize: 32,
                      color: AppColors.primary,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.shopping_cart, color: AppColors.primary, size: 34),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
