import 'package:flutter/material.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String category;

  const QuizScreen({super.key, required this.category});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  int score = 0;

  // This list will store the index of the option the user clicked for each question
  List<int> userAnswers = [];

  // Full Data Map for all categories
  final Map<String, List<Map<String, dynamic>>> allQuestions = {
    "Math": [
      {"question": "What is 15 % of 200?", "options": ["20", "25", "30", "35"], "answer": 2},
      {"question": "What is the square root of 144?", "options": ["10", "11", "12", "14"], "answer": 2},
      {"question": "Solve: 5 + 3 * 2", "options": ["16", "11", "10", "13"], "answer": 1},
      {"question": "How many sides does a Heptagon have?", "options": ["6", "7", "8", "9"], "answer": 1},
      {"question": "What is 9 squared?", "options": ["18", "72", "81", "90"], "answer": 2},
    ],
    "Science": [
      {"question": "What is the powerhouse of the cell?", "options": ["Nucleus", "Ribosome", "Mitochondria", "Vacuole"], "answer": 2},
      {"question": "Which gas do plants absorb?", "options": ["Oxygen", "Nitrogen", "Carbon Dioxide", "Hydrogen"], "answer": 2},
      {"question": "What is the chemical symbol for Gold?", "options": ["Gd", "Ag", "Au", "Fe"], "answer": 2},
      {"question": "Which planet is the largest?", "options": ["Earth", "Saturn", "Jupiter", "Neptune"], "answer": 2},
      {"question": "At what temperature does water boil?", "options": ["90°C", "100°C", "110°C", "120°C"], "answer": 1},
    ],
    "History": [
      {"question": "Who was the first US President?", "options": ["Lincoln", "Jefferson", "Washington", "Adams"], "answer": 2},
      {"question": "In which year did World War II end?", "options": ["1943", "1944", "1945", "1946"], "answer": 2},
      {"question": "Which empire built the Colosseum?", "options": ["Greek", "Roman", "Egyptian", "Ottoman"], "answer": 1},
      {"question": "Who was the 'Maid of Orleans'?", "options": ["Joan of Arc", "Victoria", "Antoinette", "Mary"], "answer": 0},
      {"question": "The Titanic sank in which year?", "options": ["1910", "1912", "1914", "1916"], "answer": 1},
    ],
    "General Knowledge": [
      {"question": "Smallest country in the world?", "options": ["Monaco", "Malta", "Vatican City", "San Marino"], "answer": 2},
      {"question": "Which ocean is the largest?", "options": ["Atlantic", "Indian", "Arctic", "Pacific"], "answer": 3},
      {"question": "How many colors are in a rainbow?", "options": ["6", "7", "8", "9"], "answer": 1},
      {"question": "Who painted the Mona Lisa?", "options": ["Van Gogh", "Picasso", "Da Vinci", "Monet"], "answer": 2},
      {"question": "Which is the longest river?", "options": ["Amazon", "Nile", "Yangtze", "Mississippi"], "answer": 1},
    ],
    "Computer Science": [
      {"question": "What does CPU stand for?", "options": ["Central Process Unit", "Central Processing Unit", "Computer Personal Unit", "Processor Unifier"], "answer": 1},
      {"question": "Language used for Flutter?", "options": ["Java", "Python", "Dart", "Swift"], "answer": 2},
      {"question": "1 Gigabyte (GB) is how many MB?", "options": ["100", "1000", "1024", "2048"], "answer": 2},
      {"question": "Who founded Microsoft?", "options": ["Steve Jobs", "Bill Gates", "Mark Zuckerberg", "Elon Musk"], "answer": 1},
      {"question": "What does HTML stand for?", "options": ["HyperText Markup Language", "HighText Machine Language", "HyperText Main Link", "HyperTool Multi Language"], "answer": 0},
    ],
    "English": [
      {
        "question": "What is a word that means the opposite of another word?",
        "options": ["Synonym", "Antonym", "Homonym", "Acronym"], "answer": 1
      },
      {
        "question": "Identify the Verb in this sentence: 'The cat ran quickly.'",
        "options": ["The", "Cat", "Ran", "Quickly"], "answer": 2
      },
      {
        "question": "Which of these is a Vowel?",
        "options": ["B", "S", "E", "T"], "answer": 2
      },
      {
        "question": "What is the plural of 'Child'?",
        "options": ["Childs", "Children", "Childrens", "Childes"], "answer": 1
      },
      {
        "question": "Which sentence is punctuated correctly?",
        "options": [
          "Where are you going.",
          "Where are you going!",
          "Where are you going?",
          "Where are you going;"
        ], "answer": 2
      },
    ],
  };

  void checkAnswer(int selectedIndex, List categoryQuestions) {
    // 1. Add the selected index to our tracking list
    userAnswers.add(selectedIndex);

    // 2. Check if the answer is correct
    if (selectedIndex == categoryQuestions[index]["answer"]) {
      score++;
    }

    // 3. Logic to move to next question or Finish
    if (index < categoryQuestions.length - 1) {
      setState(() {
        index++;
      });
    } else {
      // Navigate to Result Screen with all collected data
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            score: score,
            total: categoryQuestions.length,
            questions: categoryQuestions,
            userChoices: userAnswers,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get questions for the chosen category
    List categoryQuestions = allQuestions[widget.category] ?? allQuestions["General Knowledge"]!;
    var q = categoryQuestions[index];

    return Scaffold(
      backgroundColor: const Color(0xffA8B4FF),
      appBar: AppBar(
        title: Text("${widget.category} Quiz"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Progress Text
            Text(
              "Question ${index + 1} / ${categoryQuestions.length}",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),

            const SizedBox(height: 30),

            // Question Text
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                q["question"],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 50),

            // Options Buttons
            Expanded(
              child: ListView.builder(
                itemCount: q["options"].length,
                itemBuilder: (context, i) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xffA8B4FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                      onPressed: () => checkAnswer(i, categoryQuestions),
                      child: Text(
                        q["options"][i],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}