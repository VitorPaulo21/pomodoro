// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class EntradaTempo extends StatelessWidget {
  const EntradaTempo({
    super.key,
    required this.titulo,
    required this.valor,
    required this.increment,
    required this.decrement,
    required this.buttonCollor,
    this.isEnabled = true,
  });

  final String titulo;
  final int valor;
  final bool isEnabled;
  final Color buttonCollor;
  final void Function() increment;
  final void Function() decrement;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: [
          Text(
            titulo,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Gap(10),
          Row(
            children: [
              IconButton(
                onPressed: isEnabled ? decrement : null,
                icon: Icon(Icons.arrow_downward_outlined),
                constraints: BoxConstraints.tight(Size.square(31)),
                padding: EdgeInsets.zero,
                iconSize: 20,
                splashColor: Colors.white,
                highlightColor: Colors.white,
                style: IconButton.styleFrom(
                  backgroundColor: buttonCollor,
                  foregroundColor: Colors.white,
                ),
              ),
              Gap(10),
              Text("$valor mins"),
              Gap(10),
              IconButton(
                onPressed: isEnabled ? increment : null,
                icon: Icon(Icons.arrow_upward_outlined),
                constraints: BoxConstraints.tight(Size.square(31)),
                padding: EdgeInsets.zero,
                iconSize: 20,
                splashColor: Colors.white,
                highlightColor: Colors.white,
                style: IconButton.styleFrom(
                  backgroundColor: buttonCollor,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
