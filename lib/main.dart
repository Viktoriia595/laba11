import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/container_model.dart';
import 'widgets/slider_section.dart';
import 'widgets/container_display.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContainerModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            SliderSection(),
            SizedBox(height: 20),
            ContainerDisplay(),
          ],
        ),
      ),
    );
  }
}
