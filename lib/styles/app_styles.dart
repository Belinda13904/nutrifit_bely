import 'package:flutter/material.dart';

class AppStyles {
  // ==========================================
  // CORES DA NUTRIFIT
  // ==========================================

  static const Color verdePrincipal = Color(0xFF43E43E);

  static const Color verdeClaro = Color(0xFFA5D66A);

  static const Color verdeMedio = Color(0xFF457116);

  static const Color fundo = Color(0xFFF5FAF2);

  static const Color branco = Colors.white;

  static const Color texto = Color(0xFF073910);

  static const Color cinzaTexto = Color(0xFF666666);

  // ==========================================
  // NOME DA MARCA
  // ==========================================

  static const TextStyle nomeMarca = TextStyle(
    fontSize: 38,
    fontWeight: FontWeight.bold,
    color: branco,
  );

  // ==========================================
  // FRASE PRINCIPAL
  // ==========================================

  static const TextStyle frase = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: branco,
    height: 1.3,
  );

  // ==========================================
  // TÍTULO DOS SERVIÇOS
  // ==========================================

  static const TextStyle tituloServicos = TextStyle(
    fontSize: 27,
    fontWeight: FontWeight.bold,
    color: texto,
  );

  // ==========================================
  // SUBTÍTULO
  // ==========================================

  static const TextStyle subtitulo = TextStyle(
    fontSize: 14,
    color: verdeMedio,
  );

  // ==========================================
  // SERVIÇOS
  // ==========================================

  static const TextStyle servico = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: texto,
  );
}