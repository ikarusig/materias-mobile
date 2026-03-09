import 'package:flutter/material.dart';
import '../widgets/button_widget.dart';

class HomePage extends StatefulWidget
{
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
{
  int counter = 0;
  bool getIsEmpty() => counter == 0;
  bool getIsFull() => counter == 3;

  void increment()
  {
    setState((){
      counter++;
    });

    return;
  }

  void decrement()
  {
    setState((){
      counter--;
    });

    return;
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/img_fundo.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Acesso Liberado",
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 40,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              counter.toString(),
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 60,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                  ButtonWidget(texto: "Sair", onPressedEvent: decrement),
                  SizedBox(width: 20),
                  ButtonWidget(texto: "Entrar", onPressedEvent: increment)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
