import 'package:flutter/material.dart'; // <--- THIS WAS MISSING
import '../widgets/profile_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Professional App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          // THE ANIMATION WRAPPER
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Padding(
                  padding: EdgeInsets.only(top: 20 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: const ProfileCard(
              name: 'Ivymo',
              title: 'Flutter Developer',
              imagePath: 'assets/images/profile_pic.jpg',
            ),
          ),
          
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text('Welcome to my 3-screen challenge build!'),
          ),
          const Spacer(), 
          Padding(
            padding: const EdgeInsets.only(bottom: 50.0),
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/details'),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('View Project Details'),
            ),
          ),
        ],
      ),
    );
  }
}