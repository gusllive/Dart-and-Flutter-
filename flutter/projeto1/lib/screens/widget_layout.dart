import 'package:flutter/material.dart';
import 'package:projeto1/widgets/titulo_secao.dart';

class WidgetLayout extends StatelessWidget {
  const WidgetLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widgets de Layout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TituloSecao(titulo: 'padding'),
          Container(
            color: Colors.amberAccent,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Text('Texto com padding interno de 20px'),
            ),
          ),

          const Divider(),
          const TituloSecao(titulo: 'Align'),
          Container(
            height: 80,
            color: Colors.lightGreen,
            child: const Align(
              alignment: Alignment.bottomCenter,
              child: Text('jujujujujujujujujujujujujujujujujujujuju'),
            ),
          ),

          const Divider(),
          const TituloSecao(titulo: 'Center'),
          Container(
            height: 80,
            color: Colors.lightGreen,
            child: const Center(
              child: Text('jujujujujujujujujujujujujujujujujujujuju'),
            ),
          ),

          const Divider(),
          const TituloSecao(titulo: 'Sizedbox'),
          const Column(
            children: [
              Text('Texto acima'),
              SizedBox(height: 20),
              Text('Texto abaixo'),
            ],
          ),

          const Divider(),
          const TituloSecao(titulo: 'Expanded e Flexible em Column'),
          Container(
            height: 200,
            color: Colors.amberAccent,
            child: Column(
              children: [
                // Primeiro bloco toma 1 parte do espaço disponível
                Expanded(
                  flex: 1,
                  child: Container(
                    color: Colors.redAccent,
                    child: const Center(child: Text('Expanded (Flex 1)')),
                  ),
                ),
                // Segundo bloco toma 2 partes do espaço disponível (fica o dobro do tamanho)
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.purple,
                    child: const Center(child: Text('Expanded (Flex 2)')),
                  ),
                ), // CORREÇÃO: Parênteses e chaves alinhados corretamente aqui
              ],
            ),
          ),

          TituloSecao(titulo: 'Expanded e Flexible em row'),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  color: Colors.red,
                  child: Center(child: Text('Expanded')),
                ),
              ),
              Flexible(
                flex: 4,
                child: Container(
                  height: 50,
                  color: Colors.purple,
                  child: Center(child: Text('Flexible = 4')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
