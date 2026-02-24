import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      title: "Aplikasi Pertama",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system, 
    );
  }
}


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Aplikasi Pertamaku"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.bookmark)),
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
        ],
      ),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [

          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          SizedBox(height: 16),
          Center(
            child: Text(
              "Djazuli",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 24),

          Card(
            child: ListTile(
              leading: Icon(Icons.lock),
              title: Text("Privacy"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          SizedBox(height: 8),

          Card(
            child: ListTile(
              leading: Icon(Icons.security),
              title: Text("Security"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),

          SizedBox(height: 8),

          Card(
            child: ExpansionTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              children: [
                ListTile(
                  title: Text("Change Password"),
                  onTap: () {},
                ),
                ListTile(
                  title: Text("Notification"),
                  onTap: () {},
                ),
                ListTile(
                  title: Text("Language"),
                  onTap: () {},
                ),
              ],
            ),
          ),

          SizedBox(height: 8),

          Card(
            child: ExpansionTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              children: [
                ListTile(
                  title: Text("App Version"),
                ),
                ListTile(
                  title: Text("Terms & Conditions"),
                ),
                ListTile(
                  title: Text("Privacy Policy"),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.blue,
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home, color: Colors.red),
                Text('Home', style:TextStyle(color: Colors.red))
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shop, color: Colors.yellow,),
                Text('Keranjang', style: TextStyle(color: Colors.yellow),)
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, color: Colors.yellow),
                Text('Profil', style: TextStyle(color: Colors.yellow),)
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.logout, color: Colors.yellow),
                Text('Logout', style: TextStyle(color: Colors.yellow),)
              ],
            ),
          ],
        ),
      ),

    );
  }
}

class _SampleCard extends StatelessWidget {
  const _SampleCard({required this.cardName});
  final String cardName;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 100,
      child: Center(child: Text(cardName)),
    );
  }
}