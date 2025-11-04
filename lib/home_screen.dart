import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Home Screen'),
            ElevatedButton(
              onPressed: () => context.go("/details/123"),
              child: Text('Detail page'),
            ),
            ElevatedButton(
              onPressed: () => context.go("/navigator"),
              child: Text('Navigator page'),
            ),
          ],
        ),
      ),
    );
  }
}
