import 'package:flutter/material.dart';

void main() {
  runApp(const MazutCalculatorApp());
}

class MazutCalculatorApp extends StatelessWidget {
  const MazutCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Практична №1 — Завдання 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MazutCalculatorScreen(),
    );
  }
}

class MazutCalculatorScreen extends StatefulWidget {
  const MazutCalculatorScreen({super.key});

  @override
  State<MazutCalculatorScreen> createState() => _MazutCalculatorScreenState();
}

class _MazutCalculatorScreenState extends State<MazutCalculatorScreen> {
  final _formKey = GlobalKey<FormState>();

  final cgController = TextEditingController();
  final hgController = TextEditingController();
  final ogController = TextEditingController();
  final sgController = TextEditingController();
  final qdafController = TextEditingController();
  final wgController = TextEditingController();
  final agController = TextEditingController();
  final vgController = TextEditingController();

  double? cp;
  double? hp;
  double? op;
  double? sp;
  double? ap;
  double? vp;
  double? qp;

  double _parse(String value) {
    return double.parse(value.replaceAll(',', '.'));
  }

  void _fillVariant() {
    cgController.text = '85.5';
    hgController.text = '11.2';
    ogController.text = '0.8';
    sgController.text = '2.5';
    qdafController.text = '40.40';
    wgController.text = '2.0';
    agController.text = '0.15';
    vgController.text = '333.3';
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    final cg = _parse(cgController.text);
    final hg = _parse(hgController.text);
    final og = _parse(ogController.text);
    final sg = _parse(sgController.text);
    final qdaf = _parse(qdafController.text);
    final wg = _parse(wgController.text);
    final ag = _parse(agController.text);
    final vg = _parse(vgController.text);

    final factor = (100 - wg - ag) / 100;
    final ashFactor = (100 - wg) / 100;

    final calcCp = cg * factor;
    final calcHp = hg * factor;
    final calcOp = og * factor;
    final calcSp = sg * factor;
    final calcAp = ag * ashFactor;
    final calcVp = vg * ashFactor;

    final calcQp = qdaf * ((100 - wg - calcAp) / 100) - 0.025 * wg;

    setState(() {
      cp = calcCp;
      hp = calcHp;
      op = calcOp;
      sp = calcSp;
      ap = calcAp;
      vp = calcVp;
      qp = calcQp;
    });
  }

  @override
  void dispose() {
    cgController.dispose();
    hgController.dispose();
    ogController.dispose();
    sgController.dispose();
    qdafController.dispose();
    wgController.dispose();
    agController.dispose();
    vgController.dispose();
    super.dispose();
  }

  Widget _buildField(String label, TextEditingController controller, {String? suffix}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Введіть дані',
          suffixText: suffix,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Заповніть поле';
          }
          final parsed = double.tryParse(value.replaceAll(',', '.'));
          if (parsed == null) {
            return 'Введіть коректне число';
          }
          if (parsed < 0) {
            return 'Число не може бути від’ємним';
          }
          return null;
        },
      ),
    );
  }

  Widget _resultTile(String label, double? value, {String suffix = ''}) {
    return ListTile(
      dense: true,
      title: Text(label),
      trailing: Text(
        value == null ? '-' : '${value.toStringAsFixed(2)}$suffix',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Кушнір Катерина Вікторівна — ТВз-21'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Text(
                  'Практична робота №1\nЗавдання 2 — мобільний калькулятор для перерахунку складу мазуту на робочу масу',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 20),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildField('Cг, %', cgController),
                        _buildField('Hг, %', hgController),
                        _buildField('Oг, %', ogController),
                        _buildField('Sг, %', sgController),
                        _buildField('Qdaf, МДж/кг', qdafController),
                        _buildField('W, %', wgController),
                        _buildField('A, %', agController),
                        _buildField('V, мг/кг', vgController, suffix: 'мг/кг'),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _calculate,
                                child: const Text('Розрахувати'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _fillVariant,
                                child: const Text('Контрольний приклад'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Card(
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      const Text(
                        'Результати',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const Divider(),
                      _resultTile('Cр, %', cp),
                      _resultTile('Hр, %', hp),
                      _resultTile('Oр, %', op),
                      _resultTile('Sр, %', sp),
                      _resultTile('Aр, %', ap),
                      _resultTile('Vр, мг/кг', vp),
                      _resultTile('Qр, МДж/кг', qp),
                      const SizedBox(height: 12),
                    ],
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