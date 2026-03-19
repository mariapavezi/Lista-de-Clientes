import 'package:flutter/material.dart';
import 'package:my_app/cliente.dart';
import 'package:my_app/cliente_add_screen.dart';
import 'package:my_app/utilidades.dart';

class ClienteListaScreen extends StatefulWidget {
  const ClienteListaScreen({super.key});

  @override
  State<ClienteListaScreen> createState() => _ClienteListaScreenState();
}

class _ClienteListaScreenState extends State<ClienteListaScreen> {
  List<Cliente> clientes = [
    Cliente(id: 1, nome: "Maria", sobrenome: "Pavezi"),
    Cliente(id: 2, nome: "Ana", sobrenome: "Pavezi"),
    Cliente(id: 3, nome: "João", sobrenome: "Pavezi"),
  ]; //dentro do array vazio vamos declarar os cleintes

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: () {
            Navigator.push(//classe - redireciona para uma nova pagina "empurra uma nova tela"
              context, 
              MaterialPageRoute( //chamada de roteamento; 
                builder: (context) => ClienteAddScreen()
                )
            );
          },
          heroTag: "add_cliente",//pra identificar a origem da chamada de tela
          child: Icon(Icons.add),)
        ],
      ),
      appBar:retornarAppBar("Clientes: Lista"), //AppBar(

        // backgroundColor: Colors.blueAccent, //cor de fundo
        // foregroundColor: Colors.white, // cor da letra
        // title: Center(child: Text("Cliente: Lista")), //centralizar texto
     // ),
      body: Column(
        children: [
          ...clientes.map(
            (cliente) => 
            Container(
              width: double.infinity,
              height: 20,
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    flex: 1, 
                    child: Text(cliente.id.toString(), style: TextStyle(color: Colors.black))),
                  Expanded(
                    flex:4,
                    child: Text(cliente.nome! + ' ' + cliente.sobrenome!, style: TextStyle(color: Colors.black))),
                  IconButton(icon: Icon(Icons.delete), onPressed: () {}),
                ],
              ),
            ),
          
          ).toList(),
        ],
      ),
    );
  }
}
