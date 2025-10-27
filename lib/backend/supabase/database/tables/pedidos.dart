import '../database.dart';

class PedidosTable extends SupabaseTable<PedidosRow> {
  @override
  String get tableName => 'pedidos';

  @override
  PedidosRow createRow(Map<String, dynamic> data) => PedidosRow(data);
}

class PedidosRow extends SupabaseDataRow {
  PedidosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PedidosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get numeroPedido => getField<String>('numero_pedido');
  set numeroPedido(String? value) => setField<String>('numero_pedido', value);

  double? get totalAmount => getField<double>('total_amount');
  set totalAmount(double? value) => setField<double>('total_amount', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get cupomId => getField<String>('cupom_id');
  set cupomId(String? value) => setField<String>('cupom_id', value);

  double? get descontoPercent => getField<double>('desconto_percent');
  set descontoPercent(double? value) =>
      setField<double>('desconto_percent', value);

  double? get descontoValor => getField<double>('desconto_valor');
  set descontoValor(double? value) => setField<double>('desconto_valor', value);

  double? get totalAmountFinal => getField<double>('total_amount_final');
  set totalAmountFinal(double? value) =>
      setField<double>('total_amount_final', value);
}
