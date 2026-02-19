import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skindle/views/home/home_view.dart';
import 'package:skindle/views/home/playerdle_page.dart';
import 'package:skindle/views/home/skindle_page.dart';

void main() {
  runApp(const ProviderScope(
    child: MyApp(),
  ));
}

//final tasksProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {});

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skindle',
      theme: ThemeData(
          primarySwatch: Colors.blue,
          textTheme: Theme.of(context).textTheme.apply(
                fontFamily: 'Strike',
              )),
      home: const HomeView(),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/skindlepage':
            return MaterialPageRoute(builder: (context) => const SkindlePage());
          case '/playerdlepage':
            final gameMode = settings.arguments as String;
            return MaterialPageRoute(
                builder: (context) => PlayerdlePage(gameMode: gameMode));
          case '/homepage':
            return MaterialPageRoute(builder: (context) => const HomeView());
          default:
            return null;
        }
      },
    );
  }
}
