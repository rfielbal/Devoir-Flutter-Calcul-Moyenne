import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int cge = 0;
  int anglais = 0;
  int maths = 0;
  int cejm = 0;
  int serviceInfo = 0;
  int devApp = 0;
  int cybersecu = 0;
  double moyenne = 0;

  void _resetcounter() {
    setState(() {
      cge = 0;
      anglais = 0;
      maths = 0;
      cejm = 0;
      serviceInfo = 0;
      devApp = 0;
      cybersecu = 0;
    });
  }

  void _incrementCGE() {
    setState(() {
      cge++;
    });
  }

  void _decrementCGE() {
    setState(() {
      cge--;
    });
  }

  void _incrementAnglais() {
    setState(() {
      anglais++;
    });
  }

  void _decrementAnglais() {
    setState(() {
      anglais--;
    });
  }

  void _incrementmaths() {
    setState(() {
      maths++;
    });
  }

  void _decrementmaths() {
    setState(() {
      maths--;
    });
  }

  void _incrementcejm() {
    setState(() {
      cejm++;
    });
  }

  void _decrementcejm() {
    setState(() {
      cejm--;
    });
  }

  void _incrementServiceInfo() {
    setState(() {
      serviceInfo++;
    });
  }

  void _decrementServiceInfo() {
    setState(() {
      serviceInfo--;
    });
  }

  void _incrementDevApp() {
    setState(() {
      devApp++;
    });
  }

  void _decrementDevApp() {
    setState(() {
      devApp--;
    });
  }

  void _incrementCyber() {
    setState(() {
      cybersecu++;
    });
  }

  void _decrementCyber() {
    setState(() {
      cybersecu--;
    });
  }

  void _calculMoyenne() {
    setState(() {
      moyenne = ((cge * 2) +
              (anglais * 2) +
              (maths * 3) +
              (cejm * 3) +
              (serviceInfo * 4) +
              (devApp * 4) +
              (cybersecu * 4)) /
          22;
    });
  }

  String _message() {
    String mess = "";
    setState(() {
      if (moyenne < 8) {
        mess =
            "Vous n'avez pas obtenu votre BTS, votre moyenne est de $moyenne";
      }
      if (moyenne < 10 && moyenne >= 8) {
        mess = "Rattrapage, votre moyenne est de $moyenne";
      }
      if (moyenne >= 10) {
        mess = "Vous avez obtenu votre BTS, votre moyenne est de $moyenne";
      }
    });
    return mess;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(onPressed: _decrementCGE, icon: Icon(Icons.remove)),
              Text("CGE "),
              IconButton(
                onPressed: _incrementCGE,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$cge',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(
                  onPressed: _decrementAnglais, icon: Icon(Icons.remove)),
              Text("Anglais "),
              IconButton(
                onPressed: _incrementAnglais,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$anglais',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(onPressed: _decrementmaths, icon: Icon(Icons.remove)),
              Text("Maths "),
              IconButton(
                onPressed: _incrementmaths,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$maths',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(onPressed: _decrementcejm, icon: Icon(Icons.remove)),
              Text("CEJM "),
              IconButton(
                onPressed: _incrementcejm,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$cejm',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(
                  onPressed: _decrementServiceInfo, icon: Icon(Icons.remove)),
              Text("Support et services informatiques"),
              IconButton(
                onPressed: _incrementServiceInfo,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$serviceInfo',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(onPressed: _decrementDevApp, icon: Icon(Icons.remove)),
              Text("Developpement d'applications "),
              IconButton(
                onPressed: _incrementDevApp,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$devApp',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              IconButton(onPressed: _decrementCyber, icon: Icon(Icons.remove)),
              Text("Cybersécurité"),
              IconButton(
                onPressed: _incrementCyber,
                icon: Icon(Icons.add),
              ),
            ]),
            const Text(
              'Note :',
            ),
            Text(
              '$cybersecu',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              Text("Calculer la moyenne :"),
              IconButton(
                onPressed: _calculMoyenne,
                icon: Icon(Icons.calculate),
              ),
            ]),
            Text(
              '$moyenne',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(_message())
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _resetcounter,
        tooltip: 'calculer',
        child: const Icon(Icons.history),
      ),
    );
  }
}
