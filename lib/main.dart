import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const TipApp());
}

class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const TipScreen(),
    );
  }
}

class TipScreen extends StatefulWidget {
  const TipScreen({super.key});

  @override
  State<TipScreen> createState() => _TipScreenState();
}

class _TipScreenState extends State<TipScreen> {
  double _bill = 0;
  double _tipPercent = 15;
  double get _tip => _bill * _tipPercent / 100;
  double get _total => _bill + _tip;
  int _people = 1;
  double get _perPerson => _total / _people;

  Widget _presetButton(double percent) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _tipPercent = percent;
        });
      },
      child: Text('${percent.round()}%'),
    );
  }

  Widget _counterButton(IconData icon, VoidCallback? onPressed) {
    return IconButton(onPressed: onPressed, icon: Icon(icon));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Bill Amount',
                    prefixText: '\$ ',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _bill = double.tryParse(value) ?? 0; // Truns text into a number, but returns null if it can't.
                    });
                  },
                ),
                const SizedBox(height: 24),
                Text('Tip: ${_tipPercent.round()}%'),

                Slider(
                  value: _tipPercent,
                  min: 0,
                  max: 30,
                  divisions: 30,
                  label: '${_tipPercent.round()}%',
                  onChanged: (value) {
                    setState(() {
                      _tipPercent = value;
                    });
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _presetButton(10),
                    const SizedBox(width: 8),
                    _presetButton(15),
                    const SizedBox(width: 8),
                    _presetButton(20),
                  ],
                ),

                const SizedBox(height: 24),
                Text(
                  'Tip: \$${_tip.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(
                  'Total: \$${_total.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _counterButton(
                      Icons.remove,
                      _people > 1
                          ? () {
                              setState(() {
                                _people--;
                              });
                            }
                          : null,
                    ),
                    Text('Split: $_people'),
                    _counterButton(Icons.add, () {
                      setState(() {
                        _people++;
                      });
                    }),
                  ],
                ),
                Text('Per person: \$${_perPerson.toStringAsFixed(2)}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
