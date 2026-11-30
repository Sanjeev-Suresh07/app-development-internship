import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// 1. The question model and the list of questions
// ---------------------------------------------------------------------------

// The data for one multiple-choice question.
class Question {
  const Question(this.text, this.options, this.answerIndex);

  final String text;
  final List<String> options;

  // Position of the correct option, counting from 0.
  final int answerIndex;
}

const List<Question> questions = [
  Question(
    'Which programming language does Flutter use?',
    ['Java', 'Dart', 'Kotlin', 'Swift'],
    1,
  ),
  Question(
    'Which function is the starting point of every Dart app?',
    ['start()', 'run()', 'main()', 'init()'],
    2,
  ),
  Question(
    'Which function puts the first widget on the screen?',
    ['runApp()', 'showWidget()', 'build()', 'setState()'],
    0,
  ),
  Question(
    'Which widget arranges its children from top to bottom?',
    ['Row', 'Column', 'Stack', 'Center'],
    1,
  ),
  Question(
    'Which widget arranges its children side by side?',
    ['Column', 'Center', 'Padding', 'Row'],
    3,
  ),
  Question(
    'Which method redraws a screen after its data changes?',
    ['setState()', 'refresh()', 'reload()', 'update()'],
    0,
  ),
  Question(
    'Which kind of widget can hold data that changes?',
    ['StatelessWidget', 'ConstWidget', 'StatefulWidget', 'FixedWidget'],
    2,
  ),
  Question(
    'Which keyword marks a value that is fixed when the code is compiled?',
    ['var', 'const', 'late', 'new'],
    1,
  ),
  Question(
    'Which method turns text into a decimal number, or null if it fails?',
    [
      'double.parse',
      'double.convert',
      'double.read',
      'double.tryParse',
    ],
    3,
  ),
  Question(
    'Which method opens a new screen on top of the current one?',
    ['Navigator.push', 'Navigator.pop', 'Navigator.back', 'Navigator.close'],
    0,
  ),
];

// ---------------------------------------------------------------------------
// 2. The app and the quiz screen
// ---------------------------------------------------------------------------

// The app starts here.
void main() => runApp(const QuizApp());

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const QuizPage(),
    );
  }
}

// A StatefulWidget is used because the question and score change.
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // The state of the quiz.
  int index = 0;
  int score = 0;

  // The option the user tapped, or null if not answered yet.
  int? selected;

  bool get answered => selected != null;
  bool get finished => index >= questions.length;

  // Runs when an option is tapped.
  void choose(int option) {
    // Ignores more taps, so a question cannot be scored twice.
    if (answered) return;

    setState(() {
      selected = option;
      if (option == questions[index].answerIndex) score++;
    });
  }

  void next() {
    setState(() {
      index++;
      selected = null;
    });
  }

  // Puts everything back to the beginning.
  void restart() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Quiz'), centerTitle: true),
      // Lets the user scroll on small screens.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          // Stops the page from stretching too wide on big screens.
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            // Shows the results after the last question.
            child: finished
                ? ResultsView(
                    score: score,
                    total: questions.length,
                    onRestart: restart,
                  )
                : buildQuestion(context),
          ),
        ),
      ),
    );
  }

  // The current question with its options, feedback and Next button.
  Widget buildQuestion(BuildContext context) {
    final question = questions[index];
    final isLast = index == questions.length - 1;
    final isCorrect = selected == question.answerIndex;

    // The progress bar counts the questions already answered.
    final completed = index + (answered ? 1 : 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Question ${index + 1} of ${questions.length}'),
            ),
            Text('Score: $score'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: completed / questions.length,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 24),
        Text(
          question.text,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < question.options.length; i++)
          OptionButton(
            text: question.options[i],
            // Green for the right answer, red for a wrong choice.
            isCorrect: answered && i == question.answerIndex,
            isWrong: i == selected && i != question.answerIndex,
            // A null action disables the button.
            onTap: answered ? null : () => choose(i),
          ),
        if (answered) ...[
          const SizedBox(height: 12),
          Text(
            isCorrect
                ? 'Correct!'
                : 'Wrong. The correct answer is '
                    '${question.options[question.answerIndex]}.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isCorrect ? Colors.green.shade800 : Colors.red.shade800,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: next,
            child: Text(isLast ? 'See results' : 'Next'),
          ),
        ],
      ],
    );
  }
}

// One answer option. Its colour and icon show whether it is right or wrong.
class OptionButton extends StatelessWidget {
  const OptionButton({
    super.key,
    required this.text,
    required this.isCorrect,
    required this.isWrong,
    required this.onTap,
  });

  final String text;
  final bool isCorrect;
  final bool isWrong;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color? colour;
    Icon? icon;

    if (isCorrect) {
      colour = Colors.green.shade100;
      icon = Icon(Icons.check_circle, color: Colors.green.shade800);
    } else if (isWrong) {
      colour = Colors.red.shade100;
      icon = Icon(Icons.cancel, color: Colors.red.shade800);
    }

    return Card(
      color: colour,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        title: Text(text),
        trailing: icon,
        onTap: onTap,
      ),
    );
  }
}

// The final screen: the score, a message and a restart button.
class ResultsView extends StatelessWidget {
  const ResultsView({
    super.key,
    required this.score,
    required this.total,
    required this.onRestart,
  });

  final int score;
  final int total;
  final VoidCallback onRestart;

  // A message that depends on how well the user did.
  String get message {
    if (score == total) return 'Perfect score!';
    if (score >= 7) return 'Great job!';
    if (score >= 4) return 'Good effort. Try again to improve.';
    return 'Keep practising. You can do it!';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.emoji_events, size: 64, color: colors.primary),
            const SizedBox(height: 12),
            const Text('Your score'),
            Text(
              '$score / $total',
              style: const TextStyle(fontSize: 44, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRestart,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
