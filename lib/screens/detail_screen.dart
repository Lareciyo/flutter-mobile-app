import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  // Your Dynamic List of Projects
  final List<Map<String, String>> projects = const [
    {'title': 'Portfolio App', 'desc': 'Multi-screen Flutter app with State Management.'},
    {'title': 'Weather Tracker', 'desc': 'Real-time API integration for local forecasts.'},
    {'title': 'Task Master', 'desc': 'A productivity tool with local data storage.'},
  ];

  // The function to trigger the email to your specific address
  void _sendEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'lmcneal@perseverenow.org', // Your updated email
      queryParameters: {
        'subject': 'Inquiry from Flutter Portfolio',
      },
    );
    
    // Modern Flutter 'Url' suffix versions for Uri objects
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      debugPrint('Could not launch $emailLaunchUri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Projects'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Project Showcase",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 8),
            child: Divider(),
          ),
          
          // SCROLLABLE LIST OF PROJECTS
          Expanded(
            child: ListView.builder(
              itemCount: projects.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Icon(Icons.code, color: Colors.white),
                    ),
                    title: Text(projects[index]['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(projects[index]['desc']!),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                  ),
                );
              },
            ),
          ),

          // THE CONTACT ME BUTTON
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
            child: ElevatedButton.icon(
              onPressed: _sendEmail,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.email),
              label: const Text('Contact Me via Email', style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}