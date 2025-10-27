// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CarrinhoStruct extends BaseStruct {
  CarrinhoStruct({
    String? nome,
    double? valor,
    int? qtd,
  })  : _nome = nome,
        _valor = valor,
        _qtd = qtd;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "valor" field.
  double? _valor;
  double get valor => _valor ?? 0.0;
  set valor(double? val) => _valor = val;

  void incrementValor(double amount) => valor = valor + amount;

  bool hasValor() => _valor != null;

  // "qtd" field.
  int? _qtd;
  int get qtd => _qtd ?? 0;
  set qtd(int? val) => _qtd = val;

  void incrementQtd(int amount) => qtd = qtd + amount;

  bool hasQtd() => _qtd != null;

  static CarrinhoStruct fromMap(Map<String, dynamic> data) => CarrinhoStruct(
        nome: data['nome'] as String?,
        valor: castToType<double>(data['valor']),
        qtd: castToType<int>(data['qtd']),
      );

  static CarrinhoStruct? maybeFromMap(dynamic data) =>
      data is Map ? CarrinhoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'nome': _nome,
        'valor': _valor,
        'qtd': _qtd,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'valor': serializeParam(
          _valor,
          ParamType.double,
        ),
        'qtd': serializeParam(
          _qtd,
          ParamType.int,
        ),
      }.withoutNulls;

  static CarrinhoStruct fromSerializableMap(Map<String, dynamic> data) =>
      CarrinhoStruct(
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        valor: deserializeParam(
          data['valor'],
          ParamType.double,
          false,
        ),
        qtd: deserializeParam(
          data['qtd'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'CarrinhoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CarrinhoStruct &&
        nome == other.nome &&
        valor == other.valor &&
        qtd == other.qtd;
  }

  @override
  int get hashCode => const ListEquality().hash([nome, valor, qtd]);
}

CarrinhoStruct createCarrinhoStruct({
  String? nome,
  double? valor,
  int? qtd,
}) =>
    CarrinhoStruct(
      nome: nome,
      valor: valor,
      qtd: qtd,
    );
