import 'package:flutter/material.dart';
import 'package:tip_splitter/widgets/amount_row.dart';

class TipScreen extends StatefulWidget {
  const TipScreen({super.key});

  @override
  State<TipScreen> createState() => _TipScreenState();
}

class _TipScreenState extends State<TipScreen> {
  double bill = 50;
  double tipPercent = 15;
  int people = 2;
  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get perPerson => total / people;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tip Spiller', style: TextStyle(color: Colors.red)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              Text(
                'Bill: ${bill.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Slider(
                value: bill,
                min: 0,
                max: 500,
                divisions: 100,
                label: bill.toStringAsFixed(2),
                onChanged: (value) {
                  bill = value;
                  setState(() {});
                },
              ),
              SizedBox(height: 8.0),
              Text(
                'Tip: ${tipPercent.round()} %',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Slider(
                value: tipPercent,
                min: 0,
                max: 30,
                divisions: 30,
                label: '${tipPercent.round()} %',
                onChanged: (value) {
                  tipPercent = value;
                  setState(() {});
                },
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  Text(
                    'People',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      if (people > 1) {
                        people--;
                        setState(() {});
                      }
                    },
                    icon: Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    people.toString(),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  IconButton(
                    onPressed: () {
                      people++;
                      setState(() {});
                    },
                    icon: Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
              Divider(height: 32),
              AmountRow(value: tip.toStringAsFixed(2), label: 'Tip'),
              AmountRow(value: total.toStringAsFixed(2), label: 'Total'),
              AmountRow(
                value: perPerson.toStringAsFixed(2),
                label: 'Each Person pays',
                emphasised: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
