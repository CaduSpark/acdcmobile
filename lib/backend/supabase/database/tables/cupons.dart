import '../database.dart';

class CuponsTable extends SupabaseTable<CuponsRow> {
  @override
  String get tableName => 'cupons';

  @override
  CuponsRow createRow(Map<String, dynamic> data) => CuponsRow(data);
}

class CuponsRow extends SupabaseDataRow {
  CuponsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CuponsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get codigo => getField<String>('codigo')!;
  set codigo(String value) => setField<String>('codigo', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  double get descontoPercent => getField<double>('desconto_percent')!;
  set descontoPercent(double value) =>
      setField<double>('desconto_percent', value);

  bool get ativo => getField<bool>('ativo')!;
  set ativo(bool value) => setField<bool>('ativo', value);

  DateTime? get validade => getField<DateTime>('validade');
  set validade(DateTime? value) => setField<DateTime>('validade', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
