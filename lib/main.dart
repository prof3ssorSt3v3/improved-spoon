import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 20)),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('${PlatformDispatcher.instance.displays.length}');
    Display view = PlatformDispatcher.instance.displays.first;
    debugPrint('w:${view.size.width}, h:${view.size.height}'); //physical pixels
    debugPrint('${MediaQuery.of(context).size}'); // dpi
    debugPrint('${MediaQuery.sizeOf(context)}'); // dpi

    return Scaffold(
      body: SafeArea(
        child: ListView(
          reverse: false,
          padding: EdgeInsets.all(10.0),
          scrollDirection: Axis.vertical,
          children: [
            Text('John'),
            Text('Ryan'),
            Text('Darryl'),
            Text('Zayn'),
            SelectableText('Theo'), //we can use different widgets in the list
            Text('Obed'),
            Text('OT'),
            Text('Nada'),
            Text('Jowairia'),
            Text('Shaheena'),
            Text('Hafi'),
            Text('Chahd'),
            Text('Aymen'),
            Text('Valeria'),
            Text('Muskan'),
            Text('Tom'),
            Text('James'),
            Text('Jason'),
            Text('Jackie'),
            Text('Atlas'),
            Text('Eric'),
            Text('Remi'),
            Text('Caroline'),
            Text('Petro'),
          ],
        ),
      ),
    );
  }
}

Widget MyListView(List names) {
  return ListView.builder(
    itemCount: names.length,
    padding: EdgeInsets.all(20.0),
    itemBuilder: (context, index) {
      return Text(
        names[index],
        style: TextStyle(height: 2),
      );
    },
  );
}

//Add a ListTile around the Text

List students = [
  'John',
  'Ryan',
  'Darryl',
  'Zayn',
  'Theo',
  'Obed',
  'OT',
  'Nada',
  'Jowairia',
  'Shaheena',
  'Hafi',
  'Chahd',
  'Aymen',
  'Valeria',
  'Muskan',
  'Tom',
  'James',
  'Jason',
  'Jackie',
  'Atlas',
  'Eric',
  'Remi',
  'Caroline',
  'Petro',
];
