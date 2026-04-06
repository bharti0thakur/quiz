import 'package:flutter/material.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final List questions; // Added
  final List<int> userChoices; // Added

  const ResultScreen({
    super.key,
    required this.score,
    required this.total,
    required this.questions,
    required this.userChoices,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Quiz Summary"),
        backgroundColor: const Color(0xffA8B4FF),
        automaticallyImplyLeading: false, // Hide back button
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "Final Score: $score / $total",
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xffA8B4FF)),
          ),
          const Divider(height: 30, thickness: 1),

          // List of Questions and Answers
          Expanded(
            child: ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, i) {
                bool isCorrect = userChoices[i] == questions[i]["answer"];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Q${i + 1}: ${questions[i]["question"]}",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 10),

                        // Show User's Answer
                        Text(
                          "Your Answer: ${questions[i]["options"][userChoices[i]]}",
                          style: TextStyle(
                            color: isCorrect ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        // If wrong, show the correct one
                        if (!isCorrect)
                          Text(
                            "Correct Answer: ${questions[i]["options"][questions[i]["answer"]]}",
                            style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Play Again Button
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffA8B4FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
                child: const Text("Play Again", style: TextStyle(fontSize: 20, color: Colors.white)),
              ),
            ),
          )
        ],
      ),
    );
  }
}