import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: VoiceVerifier(),
  ));
}

class VoiceVerifier extends StatefulWidget {
  const VoiceVerifier({super.key});

  @override
  State<VoiceVerifier> createState() => _VoiceVerifierState();
}

class _VoiceVerifierState extends State<VoiceVerifier> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  bool _isSuccess = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(onResult: (val) {
          // Check if the recognized words contain "hello"
          if (val.recognizedWords.toLowerCase().contains('hello')) {
            setState(() {
              _isSuccess = true;
              _isListening = false;
            });
            _speech.stop();
          }
        });
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Voice Verifier')),
      body: Center(
        child: Text(
          _isSuccess ? "Success" : "Hello",
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: _isSuccess ? Colors.green : Colors.black,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isSuccess ? null : _listen,
        backgroundColor: _isSuccess ? Colors.grey : Colors.blue,
        child: Icon(_isListening ? Icons.mic : Icons.mic_none),
      ),
    );
  }
}