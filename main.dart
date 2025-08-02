import 'package:flutter/material.dart';

void main() {
runApp(GreetingApp());
}

class GreetingApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Greeting App',
home: GreetingPage(),
debugShowCheckedModeBanner: false,
);
}
}

class GreetingPage extends StatelessWidget {
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: Text('Greeting App'),
backgroundColor: Colors.deepPurple,
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [

// 1. Styled "Hello, World!" text (red + bold)
Text(
'Hello, World!',
style: TextStyle(
fontSize: 24,
color: Colors.red,
fontWeight: FontWeight.bold,
),
),

// 2. Additional text
SizedBox(height: 10),
Text(
'Welcome to Flutter!',
style: TextStyle(
fontSize: 18,
color: Colors.black54,
),
),

// 3. Image (Flutter logo from internet)
SizedBox(height: 20),
Image.network(
'https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png',
width: 150,
height: 150,
),

// 4. Green Button with Snackbar
SizedBox(height: 20),
ElevatedButton(
onPressed: () {
// Show Snackbar when button is pressed
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text('Button Pressed!')),
);
},
style: ElevatedButton.styleFrom(
backgroundColor: Colors.green, // Green background
foregroundColor: Colors.white, // White text
),
child: Text('Press Me'),
),
],
),
),
);
}
}
