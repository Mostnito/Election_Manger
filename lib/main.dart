import 'package:election_manager/screens/add_candidate_screen.dart';
import 'package:election_manager/screens/candidate_list_screen.dart';
import 'package:election_manager/screens/sum_candidate_screen.dart';
import 'package:election_manager/screens/update_candidate_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/candidate_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CandidateProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Election Manager',
      initialRoute: CandidateListScreen.routeName,
      routes: {
        CandidateListScreen.routeName: (context) => const CandidateListScreen(),
        AddCandidateScreen.routeName: (context) => const AddCandidateScreen(),
        UpdateCandidateScreen.routeName: (context) => const UpdateCandidateScreen(),
        SumCandidateScreen.routeName: (context) => const SumCandidateScreen(),
      },
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 218, 242, 253),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: 'Mitr',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 5, 121, 175),
        ),
      ),
      
    );
  }
}
