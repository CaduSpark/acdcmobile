import '../database.dart';

class PedidoItensTable extends SupabaseTable<PedidoItensRow> {
  @override
  String get tableName => 'pedido_itens';

  @override
  PedidoItensRow createRow(Map<String, dynamic> data) => PedidoItensRow(data);
}

class PedidoItensRow extends SupabaseDataRow {
  PedidoItensRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PedidoItensTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get pedidoId => getField<int>('pedido_id');
  set pedidoId(int? value) => setField<int>('pedido_id', value);

  String? get produtoCodigo => getField<String>('produto_codigo');
  set produtoCodigo(String? value) => setField<String>('produto_codigo', value);

  int? get quantity => getField<int>('quantity');
  set quantity(int? value) => setField<int>('quantity', value);

  double? get precoUnitario => getField<double>('preco_unitario');
  set precoUnitario(double? value) => setField<double>('preco_unitario', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
