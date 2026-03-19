import 'package:flutter/material.dart';

AppBar retornarAppBar(String titulo){
  return AppBar(
      backgroundColor: Colors.blueAccent, //cor de fundo
        foregroundColor: Colors.white, // cor da letra
        title: Center(child: Text(titulo)), //centralizar texto
  );
}