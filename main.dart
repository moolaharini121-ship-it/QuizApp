import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const QuizScreen(),
    );
  }
}

// ---------------- QUESTION MODEL ----------------

class Question {
  final String question;
  final List<String> options;
  final int correctAnswer;

  const Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

// ---------------- QUESTIONS LIST ----------------

const List<Question> questions = [
  Question(
    question: 'What is Flutter?',
    options: [
      'A programming language',
      'A UI framework',
      'A database',
      'An operating system',
    ],
    correctAnswer: 1,
  ),

  Question(
    question: 'Which language is used in Flutter?',
    options: ['Java', 'Python', 'Dart', 'C++'],
    correctAnswer: 2,
  ),

  Question(
    question: 'Which function is the entry point of a Dart program?',
    options: ['start()', 'main()', 'run()', 'init()'],
    correctAnswer: 1,
  ),

  Question(
    question: 'Which widget is used to display text in Flutter?',
    options: ['Text', 'Image', 'Container', 'Icon'],
    correctAnswer: 0,
  ),

  Question(
    question: 'Which widget arranges children vertically?',
    options: ['Row', 'Stack', 'Column', 'ListView'],
    correctAnswer: 2,
  ),

  Question(
    question: 'Which widget arranges children horizontally?',
    options: ['Column', 'Row', 'Center', 'Scaffold'],
    correctAnswer: 1,
  ),

  Question(
    question: 'Which widget is used to create a clickable button?',
    options: ['Text', 'Padding', 'ElevatedButton', 'Container'],
    correctAnswer: 2,
  ),

  Question(
    question: 'Which widget is used for scrollable lists?',
    options: ['ListView', 'Column', 'Row', 'AppBar'],
    correctAnswer: 0,
  ),

  Question(
    question: 'What is the purpose of setState()?',
    options: [
      'To close the app',
      'To update the UI',
      'To create a database',
      'To install packages',
    ],
    correctAnswer: 1,
  ),

  Question(
    question: 'Which widget provides the basic page structure?',
    options: ['Text', 'Icon', 'Scaffold', 'Padding'],
    correctAnswer: 2,
  ),
];

// ---------------- QUIZ SCREEN ----------------

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int score = 0;
  int? selectedAnswer;
  bool answerSubmitted = false;

  Question get currentQuestion => questions[currentQuestionIndex];

  // Select Answer
  void selectAnswer(int index) {
    if (answerSubmitted) {
      return;
    }

    setState(() {
      selectedAnswer = index;
      answerSubmitted = true;

      if (index == currentQuestion.correctAnswer) {
        score++;
      }
    });
  }

  // Next Question
  void nextQuestion() {
    if (!answerSubmitted) {
      return;
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = null;
        answerSubmitted = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResultScreen(score: score, totalQuestions: questions.length),
        ),
      );
    }
  }

  // Option Color
  Color getOptionColor(int index) {
    if (!answerSubmitted) {
      return Colors.white;
    }

    if (index == currentQuestion.correctAnswer) {
      return Colors.green.shade100;
    }

    if (index == selectedAnswer) {
      return Colors.red.shade100;
    }

    return Colors.white;
  }

  // Option Border Color
  Color getOptionBorderColor(int index) {
    if (!answerSubmitted) {
      return Colors.deepPurple;
    }

    if (index == currentQuestion.correctAnswer) {
      return Colors.green;
    }

    if (index == selectedAnswer) {
      return Colors.red;
    }

    return Colors.grey.shade300;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F0FF),

      appBar: AppBar(
        title: const Text(
          'Quiz App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Question Progress
              Text(
                'Question ${currentQuestionIndex + 1} '
                'of ${questions.length}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 15),

              // Progress Indicator
              LinearProgressIndicator(
                value: (currentQuestionIndex + 1) / questions.length,
                minHeight: 10,
                backgroundColor: Colors.deepPurple.shade100,
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(10),
              ),

              const SizedBox(height: 30),

              // Question Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  currentQuestion.question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Answer Options
              ...List.generate(currentQuestion.options.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),

                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),

                    onTap: () {
                      selectAnswer(index);
                    },

                    child: Container(
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: getOptionColor(index),
                        borderRadius: BorderRadius.circular(15),

                        border: Border.all(
                          color: getOptionBorderColor(index),
                          width: 2,
                        ),
                      ),

                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.deepPurple,
                            radius: 18,

                            child: Text(
                              String.fromCharCode(65 + index),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Text(
                              currentQuestion.options[index],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          if (answerSubmitted &&
                              index == currentQuestion.correctAnswer)
                            const Icon(Icons.check_circle, color: Colors.green),

                          if (answerSubmitted &&
                              index == selectedAnswer &&
                              index != currentQuestion.correctAnswer)
                            const Icon(Icons.cancel, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 10),

              // Feedback Message
              if (answerSubmitted)
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: selectedAnswer == currentQuestion.correctAnswer
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Text(
                    selectedAnswer == currentQuestion.correctAnswer
                        ? 'Correct Answer! Great job!'
                        : 'Wrong Answer! The correct answer is '
                              '${currentQuestion.options[currentQuestion.correctAnswer]}.',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,

                      color: selectedAnswer == currentQuestion.correctAnswer
                          ? Colors.green.shade900
                          : Colors.red.shade900,
                    ),
                  ),
                ),

              const SizedBox(height: 25),

              // Next Button
              ElevatedButton(
                onPressed: answerSubmitted ? nextQuestion : null,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.deepPurple.shade100,

                  padding: const EdgeInsets.all(16),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: Text(
                  currentQuestionIndex == questions.length - 1
                      ? 'View Results'
                      : 'Next Question',

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- RESULTS SCREEN ----------------

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  void restartQuiz(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const QuizScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    double percentage = (score / totalQuestions) * 100;

    String resultMessage;

    if (percentage >= 80) {
      resultMessage = 'Excellent! Amazing performance!';
    } else if (percentage >= 50) {
      resultMessage = 'Good job! Keep learning!';
    } else {
      resultMessage = 'Keep practicing! You can do better!';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF3F0FF),

      appBar: AppBar(
        title: const Text(
          'Quiz Results',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 400),

            padding: const EdgeInsets.all(30),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),

              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withValues(alpha: 0.15),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.emoji_events, size: 100, color: Colors.amber),

                const SizedBox(height: 20),

                const Text(
                  'Quiz Completed!',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Your Score',
                  style: TextStyle(fontSize: 20, color: Colors.grey),
                ),

                const SizedBox(height: 10),

                Text(
                  '$score / $totalQuestions',

                  style: const TextStyle(
                    fontSize: 45,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  '${percentage.toStringAsFixed(0)}%',

                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  resultMessage,
                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 30),

                // Restart Button
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      restartQuiz(context);
                    },

                    icon: const Icon(Icons.refresh),

                    label: const Text('Restart Quiz'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,

                      padding: const EdgeInsets.all(16),

                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
