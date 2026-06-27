import 'package:flutter/material.dart';

//método principal que inicia o app 
void main() {
  runApp(const MyApp());
}

//myapp é como se fosse o head, tem configurações como o tipo de tema é título
//Classe myapp herda o comportamento StatelessWidget, ou seja tudo é estático
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // MterialApp é uma biblioteca de componentes
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Técnico Informática',
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 183, 58, 58)),
      ),
      home: const MyHomePage(title: 'Olá mundo! '),
    );
  }
}

//Classe myhomepage é como se fosse o corpo da nossa aplicação
//ela herda o comportamento StatefulWidget, que é dinâmico, tem mudanças em tela
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
     
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    //Scaffold é alicerce
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
         mainAxisAlignment: .center,
          children: [
            const Text('Eu sou o Batman', style: TextStyle(color: Colors.indigo, fontSize: 50),),
            const Text('Você pressionou o botão:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
