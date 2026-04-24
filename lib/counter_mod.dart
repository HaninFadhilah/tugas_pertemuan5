import 'package:flutter/material.dart';

class CounterMod extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CounterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  // tambah
  void increment() {
    setState(() {
      counter++;
    });
  }

  // kurang
  void decrement() {
    setState(() {
      counter--;
    });
  }

  // reset
  void reset() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter & setState()"),
        backgroundColor: Color.fromARGB(255, 243, 33, 131),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Counter",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Text(
              "$counter",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),

            // tombol tambah
            ElevatedButton.icon(
              onPressed: increment,
              icon: Icon(Icons.add),
              label: Text("Add"),
            ),

            SizedBox(height: 10),

            // tombol minus
            ElevatedButton.icon(
              onPressed: decrement,
              icon: Icon(Icons.remove),
              label: Text("Minus"),
            ),

            SizedBox(height: 10),

            // tombol reset
            ElevatedButton.icon(
              onPressed: reset,
              icon: Icon(Icons.refresh),
              label: Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}