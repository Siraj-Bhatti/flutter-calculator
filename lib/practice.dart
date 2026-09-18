import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController t1 = TextEditingController();
  TextEditingController t2 = TextEditingController();

  String result = '0';

  void calculate(String operation) {
    double? a = double.tryParse(t1.text);
    double? b = double.tryParse(t2.text);

    if (a == null || b == null) {
      setState(() {
        result = 'Enter both numbers';
      });
      return;
    }

    double answer = 0;

    if (operation == '+') {
      answer = a + b;
    } else if (operation == '-') {
      answer = a - b;
    } else if (operation == '×') {
      answer = a * b;
    } else if (operation == '÷') {
      if (b == 0) {
        setState(() {
          result = 'Cannot divide by zero';
        });
        return;
      }
      answer = a / b;
    }

    setState(() {
      result = answer.toString();
    });
  }

  void clear() {
    t1.clear();
    t2.clear();

    setState(() {
      result = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator'), centerTitle: true),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.grey.shade200,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Result', style: TextStyle(fontSize: 15)),
                  SizedBox(height: 10),
                  Text(
                    result,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            TextFormField(
              controller: t1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'First Number',

                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextFormField(
              controller: t2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Second Number',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    calculate('+');
                  },
                  child: Text('+'),
                ),

                ElevatedButton(
                  onPressed: () {
                    calculate('-');
                  },
                  child: Text('-'),
                ),

                ElevatedButton(
                  onPressed: () {
                    calculate('×');
                  },
                  child: Text('×'),
                ),

                ElevatedButton(
                  onPressed: () {
                    calculate('÷');
                  },
                  child: Text('÷'),
                ),
              ],
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: clear, child: Text('Clear')),
            ),
          ],
        ),
      ),
    );
  }
}
