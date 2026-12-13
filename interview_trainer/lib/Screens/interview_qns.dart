import 'package:flutter/material.dart';

class InterviewQns extends StatelessWidget {
  InterviewQns({super.key});

  final Map<String, List<Map<String, String>>> questionAnswer = {
    "Flutter": [
      {
        "question": "1. Tell me about your self ?",
        "answer": "Thank you for the oppurtunity to introduce my self"
      }
    ],
    "Dart": [
      {
        "question": "What is dart ?",
        "answer": "Dart is a language."
      }
    ],
    "Java script": [
      {
        "question": "What is dart ?",
        "answer": "Dart is a language."
      }
    ],
  };


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Interview Questions"),
      ),
      body: ListView.builder(
        itemCount: questionAnswer.length,
        itemBuilder: (context, index) {
          String category = questionAnswer.keys.elementAt(index);

          List<Map<String ,String >>qnaList =questionAnswer[category]!;

          return ExpansionTile(
              title: Text(category),
              children:
                qnaList.map((qna){
                  return ListTile(
                    title: Text(qna["question"]??""),
                    subtitle: Text(qna["answer"]??""),
                  );
                }).toList(),

          );

        },
      ),
    );
  }
}
