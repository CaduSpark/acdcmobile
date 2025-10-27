import '../database.dart';

class ProdutosBlingTable extends SupabaseTable<ProdutosBlingRow> {
  @override
  String get tableName => 'produtos_bling';

  @override
  ProdutosBlingRow createRow(Map<String, dynamic> data) =>
      ProdutosBlingRow(data);
}

class ProdutosBlingRow extends SupabaseDataRow {
  ProdutosBlingRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProdutosBlingTable();

  String get codigo => getField<String>('codigo')!;
  set codigo(String value) => setField<String>('codigo', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  double? get preco => getField<double>('preco');
  set preco(double? value) => setField<double>('preco', value);

  int? get estoque => getField<int>('estoque');
  set estoque(int? value) => setField<int>('estoque', value);

  double? get largura => getField<double>('largura');
  set largura(double? value) => setField<double>('largura', value);

  double? get altura => getField<double>('altura');
  set altura(double? value) => setField<double>('altura', value);

  double? get profundidade => getField<double>('profundidade');
  set profundidade(double? value) => setField<double>('profundidade', value);

  double? get pesoLiquido => getField<double>('peso_liquido');
  set pesoLiquido(double? value) => setField<double>('peso_liquido', value);

  double? get pesoBruto => getField<double>('peso_bruto');
  set pesoBruto(double? value) => setField<double>('peso_bruto', value);

  String? get imagem => getField<String>('imagem');
  set imagem(String? value) => setField<String>('imagem', value);

  String? get situacao => getField<String>('situacao');
  set situacao(String? value) => setField<String>('situacao', value);

  double? get valorPromocional => getField<double>('valor_promocional');
  set valorPromocional(double? value) =>
      setField<double>('valor_promocional', value);

  DateTime? get dataFimPromocao => getField<DateTime>('data_fim_promocao');
  set dataFimPromocao(DateTime? value) =>
      setField<DateTime>('data_fim_promocao', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get categoriaId => getField<int>('categoria_id');
  set categoriaId(int? value) => setField<int>('categoria_id', value);
}
