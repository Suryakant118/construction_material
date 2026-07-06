import 'package:flutter/material.dart';
import 'cement_screen.dart';
import 'brick_screen.dart';
import 'coming_soon.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Civil Calculator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [

            _menuCard(
              context,
              Icons.architecture,
              "Cement Calculator",
              const CementScreen(),
            ),

            _menuCard(
              context,
              Icons.grid_view,
              "Brick Calculator",
              const BrickScreen(),
            ),

            _menuCard(
              context,
              Icons.construction,
              "Steel Calculator",
              ComingSoonScreen(title: "Steel Calculator"),
            ),

            _menuCard(
              context,
              Icons.square,
              "Tile Calculator",
              ComingSoonScreen(title: "Tile Calculator"),
            ),

            _menuCard(
              context,
              Icons.wallpaper,
              "Plaster Calculator",
              ComingSoonScreen(title: "Plaster Calculator"),
            ),

            _menuCard(
              context,
              Icons.swap_horiz,
              "Unit Converter",
              ComingSoonScreen(title: "Unit Converter"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
      BuildContext context,
      IconData icon,
      String title,
      Widget page,
      ) {
    return Card(
      elevation: 5,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 55,
              color: Colors.blue,
            ),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }
}