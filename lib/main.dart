import 'package:database/SqLite/local_database/dbProvider.dart';
import 'package:database/SqLite/local_database/Screens/splashScreen.dart';
import 'package:database/SqLite/local_database/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Dbprovider()),
        ChangeNotifierProvider(create: (_) => Themeprovider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      themeMode: context.watch<Themeprovider>().getThemeValue()
          ? ThemeMode.dark
          : ThemeMode.light,
      darkTheme: ThemeData.dark(),
      theme: ThemeData(
        // appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.white)),
        // appBarTheme: ThemeData(appBarTheme: IconThemeData(color: Colors.white)),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreenNotesApp(),
    );
  }
}
