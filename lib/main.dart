import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter/widgets.dart';
import 'First.dart';
import 'Second.dart';
import 'Third.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> with
    SingleTickerProviderStateMixin {
  late final _tabController = TabController(length: 3, vsync: this);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
              controller: _tabController,
              tabs: <Widget>[
                Tab(
                  icon: Icon(Icons.input),
                  text: "Input",
                ),
                Tab(
                  icon: Icon(Icons.timelapse_sharp),
                  text: "Proses",
                ),
                Tab(
                  icon: Icon(Icons.output),
                  text: "Output",
                )
              ],
            ),
            title: Text('Contoh Navigasi dengan Tab'),
          ),
          body: TabBarView(
            controller: _tabController,
            children: <Widget>[
              First(onNext: () => _tabController.index = 1),
              Second(onNext: () => _tabController.index = 2),
              Third(onNext: () => _tabController.index = 3)
            ],
          ),
        ));
  }
}