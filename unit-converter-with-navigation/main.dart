import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// 1. Conversion data and functions (kept outside the widgets)
// ---------------------------------------------------------------------------

// How many base units (metres) are in one of each length unit.
const Map<String, double> lengthFactors = {
  'Metre': 1.0,
  'Kilometre': 1000.0,
  'Centimetre': 0.01,
  'Mile': 1609.344,
};

// How many base units (kilograms) are in one of each weight unit.
const Map<String, double> weightFactors = {
  'Kilogram': 1.0,
  'Gram': 0.001,
  'Pound': 0.45359237,
};

const List<String> temperatureUnits = ['Celsius', 'Fahrenheit', 'Kelvin'];

// Converts to the base unit first, then from the base unit to the target.
double convertWithFactors(
  double value,
  String from,
  String to,
  Map<String, double> factors,
) {
  final base = value * factors[from]!;
  return base / factors[to]!;
}

double convertLength(double value, String from, String to) {
  return convertWithFactors(value, from, to, lengthFactors);
}

double convertWeight(double value, String from, String to) {
  return convertWithFactors(value, from, to, weightFactors);
}

// Temperature needs formulas, so Celsius is used as the middle step.
double convertTemperature(double value, String from, String to) {
  double celsius = value;
  if (from == 'Fahrenheit') celsius = (value - 32) * 5 / 9;
  if (from == 'Kelvin') celsius = value - 273.15;

  if (to == 'Fahrenheit') return celsius * 9 / 5 + 32;
  if (to == 'Kelvin') return celsius + 273.15;
  return celsius;
}

// Everything the shared converter screen needs to know about one type.
class ConverterType {
  const ConverterType({
    required this.title,
    required this.icon,
    required this.units,
    required this.convert,
    this.allowNegative = false,
  });

  final String title;
  final IconData icon;
  final List<String> units;
  final double Function(double value, String from, String to) convert;

  // Temperatures can be below zero; lengths and weights cannot.
  final bool allowNegative;
}

// The three converters, described as data. The home menu is built from this.
final List<ConverterType> converterTypes = [
  ConverterType(
    title: 'Length',
    icon: Icons.straighten,
    units: lengthFactors.keys.toList(),
    convert: convertLength,
  ),
  ConverterType(
    title: 'Weight',
    icon: Icons.scale,
    units: weightFactors.keys.toList(),
    convert: convertWeight,
  ),
  const ConverterType(
    title: 'Temperature',
    icon: Icons.thermostat,
    units: temperatureUnits,
    convert: convertTemperature,
    allowNegative: true,
  ),
];

// ---------------------------------------------------------------------------
// 2. Checks for the conversion functions (results appear in the Console)
// ---------------------------------------------------------------------------

void check(String name, double actual, double expected) {
  // A tiny difference is allowed because decimals are not stored exactly.
  final passed = (actual - expected).abs() < 0.0001;
  debugPrint('${passed ? 'PASS' : 'FAIL'}: $name');
  assert(passed, 'Check failed: $name');
}

void runChecks() {
  check('1 km = 1000 m', convertLength(1, 'Kilometre', 'Metre'), 1000);
  check('100 cm = 1 m', convertLength(100, 'Centimetre', 'Metre'), 1);
  check('1 mile = 1609.344 m', convertLength(1, 'Mile', 'Metre'), 1609.344);
  check('1 kg = 1000 g', convertWeight(1, 'Kilogram', 'Gram'), 1000);
  check('1 lb = 0.45359237 kg',
      convertWeight(1, 'Pound', 'Kilogram'), 0.45359237);
  check('100 C = 212 F',
      convertTemperature(100, 'Celsius', 'Fahrenheit'), 212);
  check('32 F = 0 C', convertTemperature(32, 'Fahrenheit', 'Celsius'), 0);
  check('0 C = 273.15 K', convertTemperature(0, 'Celsius', 'Kelvin'), 273.15);
}

// ---------------------------------------------------------------------------
// 3. The app and its screens
// ---------------------------------------------------------------------------

// The app starts here: test the functions, then show the app.
void main() {
  runChecks();
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

// Keeps a screen centred and not too wide on big screens.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: child,
        ),
      ),
    );
  }
}

// The home menu: one card for each converter.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Opens the shared converter screen with the chosen type.
  void openConverter(BuildContext context, ConverterType type) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ConverterPage(type: type)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter'), centerTitle: true),
      body: PageBody(
        child: Column(
          children: [
            for (final type in converterTypes)
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: CircleAvatar(child: Icon(type.icon)),
                  title: Text(type.title),
                  subtitle: Text(type.units.join(', ')),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => openConverter(context, type),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// One screen that is reused for length, weight and temperature.
class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key, required this.type});

  final ConverterType type;

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  String input = '';
  late String fromUnit;
  late String toUnit;

  // Runs once when the screen opens.
  @override
  void initState() {
    super.initState();
    fromUnit = widget.type.units[0];
    toUnit = widget.type.units[1];
  }

  void swapUnits() {
    setState(() {
      final oldFrom = fromUnit;
      fromUnit = toUnit;
      toUnit = oldFrom;
    });
  }

  // The number typed by the user, or null if it cannot be used.
  double? get value {
    final number = double.tryParse(input.trim());
    if (number == null || !number.isFinite) return null;
    if (number < 0 && !widget.type.allowNegative) return null;
    return number;
  }

  // The message under the text field, or null when there is no problem.
  String? get errorMessage {
    if (input.trim().isEmpty || value != null) return null;
    final number = double.tryParse(input.trim());
    if (number != null && number < 0) return 'The value cannot be negative';
    return 'Enter a valid number';
  }

  // The result, rounded to four decimals only for display.
  String get resultText {
    final number = value;
    if (number == null) return '-';
    return widget.type.convert(number, fromUnit, toUnit).toStringAsFixed(4);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      // The back arrow is added automatically.
      appBar: AppBar(title: Text(widget.type.title), centerTitle: true),
      body: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: InputDecoration(
                labelText: 'Value',
                helperText: 'Type a number to convert',
                errorText: errorMessage,
                border: const OutlineInputBorder(),
              ),
              onChanged: (text) => setState(() => input = text),
            ),
            const SizedBox(height: 16),
            UnitDropdown(
              label: 'From',
              selected: fromUnit,
              units: widget.type.units,
              onChanged: (unit) => setState(() => fromUnit = unit),
            ),
            const SizedBox(height: 8),
            Center(
              child: IconButton.filledTonal(
                tooltip: 'Swap units',
                icon: const Icon(Icons.swap_vert),
                onPressed: swapUnits,
              ),
            ),
            const SizedBox(height: 8),
            UnitDropdown(
              label: 'To',
              selected: toUnit,
              units: widget.type.units,
              onChanged: (unit) => setState(() => toUnit = unit),
            ),
            const SizedBox(height: 16),
            Card(
              color: colors.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text('Result'),
                    const SizedBox(height: 4),
                    // FittedBox shrinks very large numbers to fit.
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        resultText,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(toUnit),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              // pop closes this screen and returns to the home menu.
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.home),
              label: const Text('Back to menu'),
            ),
          ],
        ),
      ),
    );
  }
}

// A labelled dropdown menu for choosing a unit.
class UnitDropdown extends StatelessWidget {
  const UnitDropdown({
    super.key,
    required this.label,
    required this.selected,
    required this.units,
    required this.onChanged,
  });

  final String label;
  final String selected;
  final List<String> units;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          isExpanded: true,
          isDense: true,
          items: [
            for (final unit in units)
              DropdownMenuItem(value: unit, child: Text(unit)),
          ],
          onChanged: (unit) {
            if (unit != null) onChanged(unit);
          },
        ),
      ),
    );
  }
}
