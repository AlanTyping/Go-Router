import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailsScreen extends StatelessWidget {
  final String id;
  const DetailsScreen({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              toolbarHeight: 50,
              expandedHeight: 150,
              backgroundColor: Colors.blue,
              title: Text("Details", style: TextStyle(color: Colors.white)),
            ),
            SliverAppBar(
              automaticallyImplyLeading: false,
              toolbarHeight: 100,
              expandedHeight: 200,
              backgroundColor: Colors.orange,
              pinned: true,
              title: Text(
                "This is what you wished for",
                style: TextStyle(color: Colors.white),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Image.network(
                  "https://images.pexels.com/photos/326055/pexels-photo-326055.jpeg?cs=srgb&dl=pexels-pixabay-326055.jpg&fm=jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverFillRemaining(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Details Screen'),
                  ElevatedButton(
                    onPressed: () => context.go("/"),
                    child: Text('Home page'),
                  ),
                  Text(id),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
