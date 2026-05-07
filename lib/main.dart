import 'package:flutter/material.dart';

void main() {
  runApp(const CuteCatApp());
}

class CuteCatApp extends StatelessWidget {
  const CuteCatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cute Cat Gallery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final List<Map<String, String>> cats = const [
    {
      'name': 'Labubu',
      'image':
          'https://images.unsplash.com/photo-1519052537078-e6302a4968d4',
      'info': 'Labubu loves sleeping and eating snacks.',
    },
    {
      'name': 'Kitty',
      'image':
          'https://images.unsplash.com/photo-1518791841217-8f162f1e1131',
      'info': 'Kitty is playful and active.',
    },
    {
      'name': 'Oreo',
      'image':
          'https://images.unsplash.com/photo-1495360010541-f48722b34f7d',
      'info': 'Oreo enjoys playing with toys.',
    },
    {
      'name': 'Mimi',
      'image':
          'https://images.unsplash.com/photo-1574158622682-e40e69881006',
      'info': 'Mimi is cute and friendly.',
    },
  ];

  Widget buildCatCard(
    BuildContext context,
    String name,
    String image,
    String info,
  ) {
    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),
            child: Image.network(
              image,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  info,
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 15),

                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      foregroundColor: Colors.white,
                    ),

                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(name),

                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.network(
                                  image,
                                  height: 150,
                                  fit: BoxFit.cover,
                                ),

                                const SizedBox(height: 15),

                                Text(
                                  info,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },

                                child: const Text('Close'),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    child: const Text("More Info"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.pink,
              ),

              child: Text(
                'Cute Cat Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
            ),

            ListTile(
              leading: Icon(Icons.pets),
              title: Text('Cats'),
            ),

            ListTile(
              leading: Icon(Icons.info),
              title: Text('About'),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        title: const Text(
          'Cute Cat Gallery',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: cats.length,

        itemBuilder: (context, index) {
          return buildCatCard(
            context,
            cats[index]['name']!,
            cats[index]['image']!,
            cats[index]['info']!,
          );
        },
      ),
    );
  }
}