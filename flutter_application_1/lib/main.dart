import 'package:flutter/material.dart';
import 'presentation/pages/dashboard_page.dart';
import 'presentation/pages/task_list_page.dart';
import 'presentation/pages/task_detail_page.dart';
import 'presentation/pages/task_add_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardPage(),
        '/list': (context) => const ListTaskPage(),
        '/detail': (context) => const DetailTaskPage(),
        '/add': (context) => AddTaskPage(),
      },
    );
  }
}
