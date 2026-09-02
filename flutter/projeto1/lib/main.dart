import 'package:flutter/material.dart';
import 'package:projeto1/screens/ciclo_stateful_parent.dart';
import 'package:projeto1/screens/contador.dart';
import 'package:projeto1/screens/widget_conteudo.dart';
import 'package:projeto1/screens/widget_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<CatalogoItem> secoes = [
    CatalogoItem(
      titulo: 'Widgets de Conteúdo',
      icone: Icons.text_fields,
      descricao: 'Exemplos de widgets básicos ',
      destino: WidgetConteudo(),
    ),
    CatalogoItem(
      titulo: 'Widget de Layout',
      icone: Icons.view_agenda,
      descricao: 'Operações com padding, Colum',
      destino: WidgetLayout(),
    ),
    CatalogoItem(
      titulo: 'Ciclo de vida - Stateful',
      icone: Icons.sync,
      descricao: 'Entendendo o ciclo de vida de um widget',
      destino: CicloStatefulParent(),
    ),
    CatalogoItem(
      titulo: 'Contador-Setstate',
      icone: Icons.refresh,
      descricao:
          'Exemplo do contador utilizando setState e gerenciamento do estado',
      destino: Contador(),
    ),
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Widget'),
        backgroundColor: Colors.deepPurple.shade100,
      ),
      // CORREÇÃO: Usamos o Center + Column diretamente para alinhar tudo no meio da tela
      body: Center(
        child: GridView.count(
          crossAxisCount: 2,
          padding: EdgeInsets.all(16),
          crossAxisSpacing: 16,
          childAspectRatio: 1,
          children: secoes
              .map(
                (item) => GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item.destino),
                  ),
                  child: Card(
                    elevation: 4,
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Icon(item.icone, size: 20, color: Colors.blue),
                          Text(
                            item.titulo,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            item.descricao,
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class CatalogoItem {
  final String titulo;
  final IconData icone;
  final String descricao;
  final Widget destino;

  CatalogoItem({
    required this.titulo,
    required this.icone,
    required this.descricao,
    required this.destino,
  });
}
