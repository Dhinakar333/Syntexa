import 'package:flutter/material.dart';
import 'package:interview_trainer/Screens/tts_service.dart';

class TongueTwisters extends StatelessWidget {

  final TTSService tts = TTSService();

  final Map<String, List<String>> twistersByLevel = {
    "Easy": [
      "She sells seashells by the seashore.",
      "Red lorry, yellow lorry.",
      "A big black bug bit a big black bear."
    ],
    "Medium": [
      "How much wood would a woodchuck chuck if a woodchuck could chuck wood?",
      "Which wristwatches are Swiss wristwatches?",
      "Eleven benevolent elephants."
    ],
    "Hard": [
      "Six slippery snails slid slowly seaward.",
      "Fred fed Ted bread, and Ted fed Fred bread.",
      "Six sick hicks nick six slick bricks with picks and sticks."
    ],
  };

  TongueTwisters({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tongue Twisters")),
      body: ListView(
        children: twistersByLevel.entries.map((entry) {
          return ExpansionTile(
            title: Text("${entry.key} Twisters"),
            children: entry.value.map((twister) {
              return ListTile(
                title: Text(twister),
                trailing: IconButton(
                  icon: Icon(Icons.volume_up),
                  onPressed: () => tts.speak(twister),

                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
