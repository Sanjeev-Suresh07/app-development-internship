import 'package:flutter/material.dart';

// The app starts here.
void main() => runApp(const TipCalculatorApp());

// Sets up the theme and the single screen of the app.
class TipCalculatorApp extends StatelessWidget {
  const TipCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const TipPage(),
    );
  }
}

// A StatefulWidget is used because the screen changes as the user types.
class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  // The state: the three values the user can change.
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  // True when the user has typed something that is not a valid amount.
  bool invalidBill = false;

  // Getters calculate the results from the state, so they are always current.
  // "people" is never below 1, so dividing by it is safe.
  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get tipPerPerson => tip / people;
  double get totalPerPerson => total / people;

  // Runs every time the text in the bill field changes.
  void updateBill(String text) {
    // tryParse returns null for text that is not a number; use -1 then.
    final value = double.tryParse(text.trim()) ?? -1;
    final isValid = value.isFinite && value >= 0;

    setState(() {
      // Anything invalid counts as 0, so the app never crashes.
      bill = isValid ? value : 0.0;
      invalidBill = text.trim().isNotEmpty && !isValid;
    });
  }

  void addPerson() => setState(() => people++);

  void removePerson() {
    if (people > 1) {
      setState(() => people--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tip Calculator'), centerTitle: true),
      // Lets the user scroll when the keyboard or a small screen hides content.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          // Stops the page from stretching too wide on big screens.
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Card 1: bill amount.
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Bill amount',
                        prefixIcon: const Icon(Icons.receipt_long),
                        border: const OutlineInputBorder(),
                        errorText: invalidBill
                            ? 'Enter a valid number, such as 250.50'
                            : null,
                      ),
                      onChanged: updateBill,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Card 2: tip percentage and number of people.
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Tip: ${tipPercent.round()}%'),
                        Slider(
                          value: tipPercent,
                          min: 0,
                          max: 30,
                          divisions: 30,
                          label: '${tipPercent.round()}%',
                          onChanged: (value) {
                            setState(() => tipPercent = value);
                          },
                        ),
                        Row(
                          children: [
                            const Expanded(child: Text('Split between')),
                            IconButton.filledTonal(
                              tooltip: 'Remove a person',
                              icon: const Icon(Icons.remove),
                              // A null action disables the button.
                              onPressed: people > 1 ? removePerson : null,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Text(
                                '$people',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton.filledTonal(
                              tooltip: 'Add a person',
                              icon: const Icon(Icons.add),
                              onPressed: addPerson,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Card 3: the results.
                Card(
                  color: colors.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Text('Total per person'),
                        const SizedBox(height: 4),
                        // FittedBox shrinks very large numbers to fit.
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            totalPerPerson.toStringAsFixed(2),
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Divider(),
                        ResultRow(label: 'Tip per person', amount: tipPerPerson),
                        ResultRow(label: 'Total tip', amount: tip),
                        ResultRow(label: 'Total bill with tip', amount: total),
                      ],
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

// One reusable line in the results card: a label and an amount.
class ResultRow extends StatelessWidget {
  const ResultRow({super.key, required this.label, required this.amount});

  final String label;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          // Always shows two decimal places.
          Expanded(
            child: Text(
              amount.toStringAsFixed(2),
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
