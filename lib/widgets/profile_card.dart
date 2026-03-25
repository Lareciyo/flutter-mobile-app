import 'dart:ui' as ui; // Import for the Shader loading
import 'package:flutter/material.dart';

class ProfileCard extends StatefulWidget {
  final String name;
  final String title;
  final String imagePath;

  const ProfileCard({
    super.key,
    required this.name,
    required this.title,
    required this.imagePath,
  });

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> with SingleTickerProviderStateMixin {
  // 1. This holds the loaded Shader definition
  ui.FragmentShader? _pixelShader;
  late AnimationController _controller;

  @override
  void initState() {
    super.buildInitState();
    // 2. Load the shader file asynchronously when the widget starts
    _loadShader();
    
    // 3. Define the 10-second animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10), // 10s as requested
    );
  }

  // Helper function to load the shader from Step 2
  Future<void> _loadShader() async {
    final program = await ui.FragmentProgram.fromAsset('shaders/pixelate.frag');
    if (mounted) {
      setState(() {
        _pixelShader = program.fragmentShader();
        // 4. START THE 10S ANIMATION IMMEDIATELY UPON LOADING
        _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // THE PIXELATING IMAGE AREA
            SizedBox(
              width: 100,
              height: 100,
              // Use AnimatedBuilder to listen to the controller
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return ShaderBuilder(
                    shader: _pixelShader,
                    // Pass the progress to the shader uniform from Step 2
                    // Curves.easeIn makes it pixelated for longer, then clear quickly
                    progress: CurvedAnimation(parent: _controller, curve: Curves.easeIn).value, 
                    child: child!,
                  );
                },
                child: Image.asset(widget.imagePath, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 16),
            Text(widget.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(widget.title, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------------------------
// HELPER CLASS: ShaderBuilder
// This connects the Dart Animation controller to the GLSL uniforms.
// --------------------------------------------------------------------------------------
class ShaderBuilder extends StatelessWidget {
  final ui.FragmentShader? shader;
  final double progress;
  final Widget child;

  const ShaderBuilder({
    super.key,
    this.shader,
    required this.progress,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (shader == null) {
      return const CircularProgressIndicator(); // Show loading while shader loads
    }

    // This CustomPainter handles updating the uniform values in real-time
    return CustomPaint(
      painter: _ShaderPainter(shader: shader!, progress: progress),
      child: child, // The original image is passed in here
    );
  }
}

class _ShaderPainter extends CustomPainter {
  final ui.FragmentShader shader;
  final double progress;

  _ShaderPainter({required this.shader, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    // LINK THE DART UNIFORMS TO THE GLSL UNIFORMS from Step 2
    
    // Set uSize[0] = size.width, uSize[1] = size.height
    shader.setFloat(0, size.width);
    shader.setFloat(1, size.height);
    
    // Set uProgress[0] = our 10s progress value (0.0 to 1.0)
    shader.setFloat(2, progress); 

    // Paint the custom shader effect onto the original child texture
    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = shader,
    );
  }

  @override
  // Always update if the progress changes
  bool shouldRepaint(_ShaderPainter oldDelegate) => oldDelegate.progress != progress;
}