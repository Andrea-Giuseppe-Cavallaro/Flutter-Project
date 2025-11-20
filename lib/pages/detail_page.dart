import 'package:andrea_giuseppe_cavallaro_esame/models/model.dart';
import 'package:andrea_giuseppe_cavallaro_esame/pages/home_page.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  static const String routeName = '/detail';

  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route == null || route.settings.arguments == null) {
      return Scaffold(
        body: Center(
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("No Project Selected"),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, HomePage.routeName);
                },
                child: const Text("Go to Home Page"),
              ),
            ],
          ),
        ),
      );
    }

    final args = ModalRoute.of(context)!.settings.arguments as List;
    final project = args[0] as Model;
    final color = args[1] as Color;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, project.isFavorite);
          },
        ),
        title: Text(project.name),
        centerTitle: true,
        backgroundColor: color,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                project.image,
                width: 500,
                fit: BoxFit.contain,
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(project.name),
                Text('Porfolio Modal: ${project.id}'),
                IconButton(
                  icon: Icon(
                    project.isFavorite ? Icons.star : Icons.star_border,
                    color: Colors.red,
                  ),

                  onPressed: () {
                    setState(() {
                      project.isFavorite = !project.isFavorite;
                    });
                  },
                ),
              ],
            ),

            Text(project.description),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context, project);
        },
        child: Center(child: Text("Delete")),
      ),
    );
  }
}
