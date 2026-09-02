import 'package:flutter/material.dart';
import 'package:projeto1/widgets/titulo_secao.dart';

class WidgetConteudo extends StatelessWidget {
  const WidgetConteudo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget de conteúdo'),
        backgroundColor: Colors.deepPurple.shade100, // Um charme visual extra
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          const TituloSecao(titulo: 'TEXTO JUBALÃO'),
          const TituloSecao(titulo: 'texto jubalinha'),
          const Divider(),
          const TituloSecao(titulo: 'imagem'),
          Image.network('https://picsum.photos/id/237/200/300', height: 200),
          const Divider(),
          const TituloSecao(titulo: 'Ícone'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.favorite, color: Colors.red, size: 32),
              Icon(Icons.star, color: Colors.amber, size: 32),
              Icon(Icons.settings, color: Colors.blue, size: 32),
            ],
          ),
          const Divider(),
          TituloSecao(titulo: 'Elevated button'),
          ElevatedButton(onPressed: () {}, child: Text('Clique aqui')),
        ],
      ),
    );
  }
}
