import 'package:flutter/material.dart';
import 'preview_screen.dart';
import '../widgets/robot_dialog.dart';

class InputScreen extends StatefulWidget {
  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  String userText = '';
  double fontSize = 20;

  void _showRobotDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => RobotDialog(message: message),
    );
  }

  Future<void> _navigateToPreview() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PreviewScreen(text: userText, fontSize: fontSize),
      ),
    );

    if (result == 'ok') {
      _showRobotDialog('Cool!');
    } else if (result == 'cancel') {
      _showRobotDialog('Let’s try something else');
    } else {
      _showRobotDialog('Don’t know what to say');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Text Input')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Enter your text'),
              onChanged: (val) => userText = val,
            ),
            SizedBox(height: 20),
            Text('Font size: ${fontSize.toInt()}'),
            Slider(
              min: 10,
              max: 50,
              value: fontSize,
              onChanged: (val) => setState(() => fontSize = val),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _navigateToPreview,
              child: Text('Preview'),
            ),
          ],
        ),
      ),
    );
  }
}