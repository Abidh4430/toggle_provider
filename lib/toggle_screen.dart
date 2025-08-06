import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toggle_provider/toggle_provider.dart';


class ToggleScreen extends StatefulWidget {
  const ToggleScreen({super.key});

  @override
  State<ToggleScreen> createState() => _ToggleScreenState();
}

class _ToggleScreenState extends State<ToggleScreen> {
  @override
  Widget build(BuildContext context) {
    final toggleprovider = Provider.of<ToggleProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Toggle"),
      ), 
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text(toggleprovider.ison ? "ON" : "OFF")),
          SizedBox(height: 10),
          Center(
            child: ElevatedButton(
              onPressed: () {
                toggleprovider.toggle();
              },
              child: Text(toggleprovider.ison ? "TURN OFF" : "TURN ON"),
            ),
          ),
        ],
      ), 
    ); 
  }
}