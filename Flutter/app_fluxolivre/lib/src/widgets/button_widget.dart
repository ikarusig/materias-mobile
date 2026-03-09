
import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  
  final String texto;
  final void Function() onPressedEvent;

  const ButtonWidget({
    super.key,
    required this.texto,
    required this.onPressedEvent
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressedEvent,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(110, 75),
        backgroundColor: Color(0xFAEFFAEF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
      ),
      child: Text(texto, style: TextStyle(
          color: Color(0xFF114455),
          fontSize: 20,
          fontWeight: FontWeight.w400
      )
      )
    );
  }
}