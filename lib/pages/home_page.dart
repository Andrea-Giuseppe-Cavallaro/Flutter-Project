import 'dart:math';
import 'package:flutter/material.dart';
import 'package:andrea_giuseppe_cavallaro_esame/models/model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  static const String routeName = "/";
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Model>> futureProjects;

  List<Model> projects = [];
  bool globalFavored = false;
  bool initialized = false;

  @override
  void initState() {
    super.initState();
    futureProjects = httpRequest();
  }

  Future<List<Model>> httpRequest() async {
    final response = await http.get(
      Uri.parse(
        'https://my-json-server.typicode.com/zoelounge/menupizza/projects',
      ),
    );
    final jsonData = json.decode(response.body) as List<dynamic>;
    return List.from(jsonData).map((e) => Model.fromJson(e)).toList();
  }

  void globalSetFavored() {
    setState(() {
      globalFavored = !globalFavored;
      for (final project in projects) {
        project.isFavorite = globalFavored;
      }
    });
  }

  void deleteFavoredProjects() {
    setState(() {
      projects.removeWhere((project) => project.isFavorite);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Project App"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        actions: [
          Row(
            spacing: 10,
            children: [
              ElevatedButton(
                onPressed: globalSetFavored,
                child: Row(
                  spacing: 10,
                  children: [
                    Text(globalFavored ? "UnToggle All" : "Toggle All"),
                    Icon(
                      globalFavored ? Icons.star : Icons.star_border,
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: deleteFavoredProjects,
                child: Row(
                  spacing: 10,
                  children: [
                    Text("Delete all Favorite"),
                    Icon(Icons.delete, color: Colors.red),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),

      body: FutureBuilder<List<Model>>(
        future: futureProjects,
        builder: (context, snapshot) {
          final Random random = Random();

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Errore: ${snapshot.error}"));
          }

          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData &&
              !initialized) {
            projects = snapshot.data!;
            initialized = true;
          }

          if (projects.isEmpty) {
            return const Center(child: Text("No projects found."));
          }

          return ListView.builder(
            itemCount: projects.length,
            itemBuilder: (context, index) {
              final project = projects[index];
              final color = Color.fromARGB(
                150,
                random.nextInt(255),
                random.nextInt(255),
                random.nextInt(255),
              );

              return Container(
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  tileColor: color,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 40,
                  ),
                  leading: Image.network(
                    project.image,
                    width: 80,
                    fit: BoxFit.contain,
                  ),
                  title: Text(project.name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        project.isFavorite ? Icons.star : Icons.star_border,
                        color: Colors.red,
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right),
                    ],
                  ),

                  onTap: () async {
                    final result = await Navigator.pushNamed(
                      context,
                      DetailPage.routeName,
                      arguments: [project, color],
                    );

                    if (result is Model) {
                      setState(() {
                        projects.remove(result);
                      });
                    } else if (result is bool) {
                      setState(() {
                        project.isFavorite = result;
                      });
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
