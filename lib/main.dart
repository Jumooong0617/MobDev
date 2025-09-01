import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('My Profile')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(builder: (context, constraints) {
            // Calculate width for 2 columns with spacing
            final double spacing = 12;
            final double totalSpacing = spacing; // one gap between two columns
            final double imageWidth = (constraints.maxWidth - totalSpacing) / 2;
            final double imageHeight = 120;

            return Column(
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/images/me.jpg'),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Ulysses M. Linatoc Jr.',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Bachelor of Computer Science',
                  style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade100,
                  ),
                  child: const Text(
                    '''I am a passionate college student who loves coding and technology. 
In my free time, I enjoy building plastic models, and listening to K-Pop. 
This app shows some pictures representing me and my interests.''',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 24),

                // Grid of 4 images in 2 columns with spacing
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    SizedBox(
                      width: imageWidth,
                      height: imageHeight,
                      child: const Image(
                        image: AssetImage('assets/images/mywives.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: imageWidth,
                      height: imageHeight,
                      child: const Image(
                        image: AssetImage('assets/images/mywivess.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: imageWidth,
                      height: imageHeight,
                      child: const Image(
                        image: AssetImage('assets/images/hobby.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      width: imageWidth,
                      height: imageHeight,
                      child: const Image(
                        image: AssetImage('assets/images/amazing.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Last image spanning full width and aligned with grid edges
                SizedBox(
                  width: constraints.maxWidth,
                  height: 200,
                  child: const Image(
                    image: AssetImage('assets/images/beautiful.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            );
          }),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
