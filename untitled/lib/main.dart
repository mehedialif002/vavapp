import 'package:flutter/material.dart';
import 'broadcast.dart';
import 'ImagePage.dart';
import 'VideoPage.dart';
import 'AudioPage.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Homepage(),
    );
  }
}
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String selectedOption = 'Select';
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('home'),
        backgroundColor: Colors.amber,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
                accountName: Text('Multix'),
                accountEmail: Text(' '),
            ),

            ListTile(
              title: const Text('Broadcast Receiver'),
              trailing: Icon(Icons.arrow_forward),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (cnx){return broadcast();}));

              },
            ),


            ListTile(
              title: Text('Image'),
              trailing: Icon(Icons.arrow_forward),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const ImagePage()));
              },
            ),
            ListTile(
              title: Text('Video'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const VideoPage()));
              },
            ),
            ListTile(
              title: Text('audio'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AudioPage()));
              },
            ),

          ],


        ),
      ),
    );
  }
}
