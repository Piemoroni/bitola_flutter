import 'package:flutter/material.dart';

class Calculo extends StatefulWidget {
  const Calculo({super.key});

  @override
  State<Calculo> createState() => _CalculoState();
}

class _CalculoState extends State<Calculo> {

  double corrente = 0.0;
  double distancia = 0.0;

  double bitola110 = 0.0;
  double bitola220 = 0.0;

  void calcular() {
    bitola110 = (2 * corrente * distancia) / 294.64;
    bitola220 = (2 * corrente * distancia) / 510.4;

    setState(() {});
  }

  void mostrarResultado() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Resultado"),
        content: Text(
          "A bitola recomendada para Tensão 127V é: ${bitola110.toStringAsFixed(2)}\n\n"
          "A bitola recomendada para Tensão 220V é: ${bitola220.toStringAsFixed(2)}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Widget campo(String label, Function(String) onChanged) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.black54),
        ),
        const SizedBox(height: 10),
        TextField(
          decoration: const InputDecoration(
            hintText: "Digite o valor",
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          onChanged: onChanged,
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [

          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/fundo.jpg"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.white70,
                  BlendMode.lighten,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [

                const SizedBox(height: 40),

                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/logo.png"),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                campo("Distância (m):",
                    (v) => distancia = double.tryParse(v) ?? 0),

                campo("Corrente (A):",
                    (v) => corrente = double.tryParse(v) ?? 0),

                ElevatedButton(
                  onPressed: () {
                    calcular();
                    mostrarResultado(); // 🔥 popup
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text("Calcular"),
                ),

                const SizedBox(height: 30),

                Text(
                  "A bitola recomendada para Tensão 127V é: ${bitola110.toStringAsFixed(2)}",
                ),
                const SizedBox(height: 10),
                Text(
                  "A bitola recomendada para Tensão 220V é: ${bitola220.toStringAsFixed(2)}",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}