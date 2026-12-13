import 'package:flutter/material.dart';
import 'package:interview_trainer/Screens/interview_qns.dart';
import 'package:interview_trainer/Screens/one_minute.dart';
import 'package:interview_trainer/Screens/tongue_twisters.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData.dark(),
      home: HomeScreen(),
      debugShowCheckedModeBanner:false ,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,
          title: Text("Interview Trainer")),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Interview Trainer")
                ]
                )
            ),
            ListTile(
              title: Text("Tongue Twisters"),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>TongueTwisters()));
              },
            ),
            ListTile(
              title: Text("Interview Questions"),
              onTap: (){
                Navigator.push(context,
                MaterialPageRoute(builder: (context)=>InterviewQns()));
              },
            ),
            ListTile(
              title: Text("One-Minute Speak"),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>OneMinute()));
              },
            ),

          ],
        ),
      ),
      body: Column(),
    );
  }
}
