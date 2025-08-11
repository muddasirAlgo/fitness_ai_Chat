// import 'package:speech_to_text/speech_to_text.dart';

// class VoiceService {
//   final SpeechToText _speech = SpeechToText();
//   String _recognizedText = '';

//   bool get isListening => _speech.isListening;

//   Future<bool> initSpeech() async {
//     return await _speech.initialize(
//       onStatus: (status) => print('Speech status: $status'),
//       onError: (error) => print('Speech error: $error'),
//     );
//     }

//   Future<void> startListening(Function(String) onResult) async {
//     _recognizedText = '';
//     await _speech.listen(
//       onResult: (result) {
//         if (result.finalResult && result.recognizedWords.trim().isNotEmpty && result.recognizedWords.trim().length > 2) {
//           _recognizedText = result.recognizedWords.trim();
//           onResult(_recognizedText);
//         }
//       },
//       listenMode: ListenMode.confirmation,
//       cancelOnError: true,
//       listenFor: const Duration(seconds: 10),
//       pauseFor: const Duration(seconds: 2),
//       partialResults: false,
//       localeId: 'en_US',
//       onSoundLevelChange: (level) {
//         // print('Sound level: $level');
//       },
//     );
//   }

//   Future<void> stopListening() async {
//     await _speech.stop();
//   }
// }
