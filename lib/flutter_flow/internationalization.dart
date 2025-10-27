import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['pt', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? ptText = '',
    String? enText = '',
  }) =>
      [ptText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // welcome_page
  {
    'pwelylak': {
      'pt': 'Bem Vindo',
      'en': '',
    },
    'qas4llwb': {
      'pt': 'Faça parte da familia ACDC Eletronicos!',
      'en': '',
    },
    '8kc93fj5': {
      'pt': 'Entrar',
      'en': '',
    },
    '863kc72c': {
      'pt': 'Home',
      'en': '',
    },
  },
  // Inicio
  {
    '3722eu5f': {
      'pt': 'Bem Vindo!',
      'en': '',
    },
    'vyrgsdcm': {
      'pt': 'Inicio',
      'en': '',
    },
  },
  // login_page
  {
    'zda0imla': {
      'pt': 'Login',
      'en': '',
    },
    'oosy8rra': {
      'pt': 'Email',
      'en': '',
    },
    'sizpr385': {
      'pt': 'Senha',
      'en': '',
    },
    '3saqr2y9': {
      'pt': 'Lembrar de mim',
      'en': '',
    },
    'c9mk885u': {
      'pt': 'Esqueceu a senha?',
      'en': '',
    },
    'co63ueri': {
      'pt': 'Entrar',
      'en': '',
    },
    'y8119osn': {
      'pt': 'Não tem uma conta? ',
      'en': '',
    },
    'm6e2vqbt': {
      'pt': ' Cadastrar',
      'en': '',
    },
    'ldf43k9h': {
      'pt': 'Home',
      'en': '',
    },
  },
  // signup_page
  {
    '23aq45zb': {
      'pt': 'Cadastro',
      'en': '',
    },
    '6wq0t2t0': {
      'pt': 'Already have an account?',
      'en': '',
    },
    'sa2n0o9j': {
      'pt': ' Login',
      'en': '',
    },
    'kph1yhwl': {
      'pt': 'Home',
      'en': '',
    },
  },
  // forgot_password_page
  {
    'qs2mhh0q': {
      'pt': 'Recuperar Senha',
      'en': '',
    },
    'w2semfkm': {
      'pt':
          'Digite o e-mail associado à sua conta e enviaremos um e-mail com um código para redefinir sua senha',
      'en': '',
    },
    '7sxcs50y': {
      'pt': 'Home',
      'en': '',
    },
  },
  // verify_otp_page
  {
    '9blyqzi4': {
      'pt': 'Verificação',
      'en': '',
    },
    'yjgftplu': {
      'pt':
          'Digite o codigo que foi enviado para seu e-mail e verifique completamente sua conta.',
      'en': '',
    },
    '57ha3m0x': {
      'pt': 'Não recebeu o código?',
      'en': '',
    },
    've6d7hyo': {
      'pt': ' Reenviar Email',
      'en': '',
    },
    '8lgo0cj6': {
      'pt': 'Home',
      'en': '',
    },
  },
  // foodii_recommended_page
  {
    '1uu0jg93': {
      'pt': 'Foodii Recommended',
      'en': '',
    },
    'cxx9t3pk': {
      'pt': 'Home',
      'en': '',
    },
  },
  // ListaCategoria
  {
    'fa8jeyxx': {
      'pt': 'Categorias',
      'en': '',
    },
    'xyltk33c': {
      'pt': 'Home',
      'en': '',
    },
  },
  // explore_page
  {
    'pzcx345o': {
      'pt': 'Categorias',
      'en': '',
    },
  },
  // best_recipes_page
  {
    'nvc6r6xv': {
      'pt': 'Best Recipes',
      'en': '',
    },
    'vl15nozx': {
      'pt': 'Home',
      'en': '',
    },
  },
  // all_chefs_page
  {
    'vy4bv21h': {
      'pt': 'Chefs',
      'en': '',
    },
    'greh0sf4': {
      'pt': 'Home',
      'en': '',
    },
  },
  // chef_details_page
  {
    'f9p251uv': {
      'pt': ' ',
      'en': '',
    },
    '74y3h324': {
      'pt': 'Home',
      'en': '',
    },
  },
  // chef_all_recipes_page
  {
    '5alwdybk': {
      'pt': 'Recipes',
      'en': '',
    },
    'pd268xv4': {
      'pt': 'Home',
      'en': '',
    },
  },
  // CompraRapida
  {
    'v7vkbpz6': {
      'pt': 'Favourites',
      'en': '',
    },
    '3rei4b2i': {
      'pt': 'Rápido',
      'en': '',
    },
  },
  // Conta
  {
    '59pqcggj': {
      'pt': 'Profile',
      'en': '',
    },
    '1fao4503': {
      'pt': 'Conta',
      'en': '',
    },
  },
  // profile_dummy_page
  {
    'y0l2xv3a': {
      'pt':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur?\nAt vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi, id est laborum et dolorum fuga. Et harum quidem rerum facilis est et expedita distinctio. Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo minus id quod maxime placeat facere possimus, omnis voluptas assumenda est, omnis dolor repellendus. Temporibus autem quibusdam et aut officiis debitis aut rerum necessitatibus saepe eveniet ut et voluptates repudiandae sint et molestiae non recusandae. Itaque earum rerum hic tenetur a sapiente delectus, ut aut reiciendis voluptatibus maiores alias consequatur aut perferendis doloribus asperiores repellat.',
      'en': '',
    },
    'e9bsa11f': {
      'pt': 'Home',
      'en': '',
    },
  },
  // language_page
  {
    'sti84e5b': {
      'pt': 'Language',
      'en': '',
    },
    '0j8fceyr': {
      'pt': 'English',
      'en': '',
    },
    'nrcxfaw0': {
      'pt': 'French',
      'en': '',
    },
    'ep99q6yg': {
      'pt': 'Chinese',
      'en': '',
    },
    'ww2nv5kr': {
      'pt': 'Arabic',
      'en': '',
    },
    'm0kqt31t': {
      'pt': 'Urdu',
      'en': '',
    },
    'warmr8na': {
      'pt': 'Home',
      'en': '',
    },
  },
  // edit_profile_page
  {
    'flll0lsw': {
      'pt': 'Edit Profile',
      'en': '',
    },
    'qc2b1mky': {
      'pt': 'Home',
      'en': '',
    },
  },
  // help_page
  {
    'm903e2zw': {
      'pt': 'Help',
      'en': '',
    },
    '8g5cb6g6': {
      'pt': 'Home',
      'en': '',
    },
  },
  // Carrinho
  {
    '8aa96nbc': {
      'pt': 'Add New Recipe',
      'en': '',
    },
    '0dtznn7h': {
      'pt': 'Basic Information',
      'en': '',
    },
    'qpshxa08': {
      'pt': 'Recipe Ingredients',
      'en': '',
    },
    'num7wlk1': {
      'pt': 'Cooking Steps',
      'en': '',
    },
    '4iaz638g': {
      'pt': 'Carrinho',
      'en': '',
    },
  },
  // notifications_page
  {
    'du6clxmn': {
      'pt': 'Notifications',
      'en': '',
    },
    '48qtt76g': {
      'pt': 'Home',
      'en': '',
    },
  },
  // Loginnew
  {
    'otk1oaz5': {
      'pt': 'Bem Vindo',
      'en': '',
    },
    'qgrkhpq4': {
      'pt': 'Email',
      'en': '',
    },
    'ayimxhri': {
      'pt': 'Senha',
      'en': '',
    },
    'ehb5bpmg': {
      'pt': 'Entrar',
      'en': '',
    },
    'i4776f08': {
      'pt': 'Ou entre com',
      'en': '',
    },
    'edti6yik': {
      'pt': 'Continue com Google',
      'en': '',
    },
    '9y2f6k5t': {
      'pt': 'Não tem uma conta? ',
      'en': '',
    },
    'hzc47uch': {
      'pt': 'Cadastrar',
      'en': '',
    },
    '36i7a2md': {
      'pt': 'Home',
      'en': '',
    },
  },
  // CadastroNew
  {
    'ao1vcv78': {
      'pt': 'Crie sua conta',
      'en': '',
    },
    'c78unpm9': {
      'pt': 'Nome',
      'en': '',
    },
    'dufmofjq': {
      'pt': 'Sobrenome',
      'en': '',
    },
    'cfcli7l7': {
      'pt': 'Telefone',
      'en': '',
    },
    'ok4pp62x': {
      'pt': 'Email',
      'en': '',
    },
    'ihjc0x0z': {
      'pt': 'Senha',
      'en': '',
    },
    '11xbty1v': {
      'pt': 'Confirmar Senha',
      'en': '',
    },
    '60ln7pwg': {
      'pt': 'Criar Conta',
      'en': '',
    },
    'bvjria01': {
      'pt': 'OU',
      'en': '',
    },
    'v7dw6wm8': {
      'pt': 'Continuar com Google',
      'en': '',
    },
    'es14pbxy': {
      'pt': 'Já tem uma conta?',
      'en': '',
    },
    'prw15ria': {
      'pt': ' Entrar',
      'en': '',
    },
    'du1noahn': {
      'pt': 'UserName',
      'en': '',
    },
    'iyfl4wer': {
      'pt': 'Overall',
      'en': '',
    },
    'yeqmy1ls': {
      'pt': '5',
      'en': '',
    },
    'ne4kmr6h': {
      'pt':
          'Nice outdoor courts, solid concrete and good hoops for the neighborhood.',
      'en': '',
    },
    'p530como': {
      'pt': 'Home',
      'en': '',
    },
  },
  // ProdutosDetalhadosT
  {
    'gi2wlh4n': {
      'pt':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
      'en': '',
    },
    '0bv9ypgg': {
      'pt': 'Adicionar',
      'en': '',
    },
    'jircn1t4': {
      'pt': 'ver',
      'en': '',
    },
    'kpbgg9vm': {
      'pt': 'Voltar',
      'en': '',
    },
    'l6y63n3w': {
      'pt': 'Home',
      'en': '',
    },
  },
  // ListaProdutos
  {
    '2hsmgbvd': {
      'pt': 'Produtos',
      'en': '',
    },
    '8oz9zvi5': {
      'pt': 'Home',
      'en': '',
    },
  },
  // CarrinhoT
  {
    'wub4qe6r': {
      'pt': 'Back',
      'en': '',
    },
    'cq1u6k8l': {
      'pt': 'Carrinho',
      'en': '',
    },
    'viakb9s9': {
      'pt': 'Controller Basic',
      'en': '',
    },
    'mh7mm8af': {
      'pt': '\$125.50',
      'en': '',
    },
    'z8be5s36': {
      'pt': 'Quanity: 1',
      'en': '',
    },
    'ya0w6afy': {
      'pt': 'Digite seu CEP',
      'en': '',
    },
    'duh02kgf': {
      'pt': 'Calcular',
      'en': '',
    },
    'tt6lozm2': {
      'pt': 'Valor Produtos',
      'en': '',
    },
    'u88juxd9': {
      'pt': '\$125.50',
      'en': '',
    },
    '65jplv35': {
      'pt': 'Frete',
      'en': '',
    },
    '3dyycj8z': {
      'pt': 'Total',
      'en': '',
    },
    'ybapahc3': {
      'pt': '\$137.75',
      'en': '',
    },
    'qbuuwzte': {
      'pt': 'Checkout (\$137.75)',
      'en': '',
    },
    'mjfh4ikl': {
      'pt': 'Home',
      'en': '',
    },
  },
  // teste
  {
    'i66hfi0e': {
      'pt': 'Carrinho',
      'en': '',
    },
    'ynemt1i8': {
      'pt': 'Smartphone Galaxy S24',
      'en': '',
    },
    'lb1hsdxu': {
      'pt': 'Cor: Preto, 128GB',
      'en': '',
    },
    '3c3mvmv8': {
      'pt': 'R\$ 2.499,00',
      'en': '',
    },
    '7ygm8ecj': {
      'pt': '1',
      'en': '',
    },
    'i2iyt5qg': {
      'pt': 'Notebook Dell Inspiron',
      'en': '',
    },
    '721n4gle': {
      'pt': 'Intel i5, 8GB RAM, 256GB SSD',
      'en': '',
    },
    'abjh6xr6': {
      'pt': 'R\$ 3.299,00',
      'en': '',
    },
    '71vx1g51': {
      'pt': '2',
      'en': '',
    },
    'y2m7nra3': {
      'pt': 'Fone Bluetooth Sony',
      'en': '',
    },
    '55p91pjd': {
      'pt': 'Cancelamento de ruído ativo',
      'en': '',
    },
    '696ocf93': {
      'pt': 'R\$ 899,00',
      'en': '',
    },
    'isermuq3': {
      'pt': '1',
      'en': '',
    },
    'yz7adfhe': {
      'pt': 'Resumo do Pedido',
      'en': '',
    },
    'itsnlhut': {
      'pt': 'Subtotal (4 itens)',
      'en': '',
    },
    'e8k5zmly': {
      'pt': 'R\$ 9.997,00',
      'en': '',
    },
    'q2sobmmp': {
      'pt': 'Frete',
      'en': '',
    },
    'ze4sua94': {
      'pt': 'R\$ 29,90',
      'en': '',
    },
    'pvgcc96b': {
      'pt': 'Desconto',
      'en': '',
    },
    'anubkfuu': {
      'pt': '- R\$ 200,00',
      'en': '',
    },
    'pmmlml8m': {
      'pt': 'Total',
      'en': '',
    },
    '53sr1gt6': {
      'pt': 'R\$ 9.826,90',
      'en': '',
    },
    '2d09quga': {
      'pt': 'Finalizar Compra',
      'en': '',
    },
    'nm3s9fob': {
      'pt': 'Continuar Comprando',
      'en': '',
    },
  },
  // form_field
  {
    'd3uc67if': {
      'pt': 'Procure aqui!',
      'en': '',
    },
  },
  // auth_methods_divider
  {
    'xg8zaj3l': {
      'pt': 'OU',
      'en': '',
    },
  },
  // social_auth_button
  {
    'tcd4dj0d': {
      'pt': 'Continuar com Google',
      'en': '',
    },
  },
  // password_input_field
  {
    'pirbza9x': {
      'pt': 'Senha',
      'en': '',
    },
  },
  // food_category_chip
  {
    'm28nl5nk': {
      'pt': 'Componentes',
      'en': '',
    },
  },
  // trending_recipe_item
  {
    'a4kn4436': {
      'pt': 'Componente',
      'en': '',
    },
    '8ilgopm7': {
      'pt': 'R\$0,03',
      'en': '',
    },
  },
  // recipe_header
  {
    'ou4h2qsa': {
      'pt': 'Informações',
      'en': '',
    },
  },
  // no_favourite_recipe
  {
    'b8cwfchx': {
      'pt': 'No Favoruite Recipe',
      'en': '',
    },
  },
  // recipe_image_upload
  {
    'vetr7q0a': {
      'pt': 'Tap to upload a recipe image',
      'en': '',
    },
  },
  // add_ingredient_tile
  {
    'civ7xxjf': {
      'pt': 'Ingredient',
      'en': '',
    },
  },
  // add_ingredients_dialog
  {
    'hw4r250m': {
      'pt': 'Add an Ingredient',
      'en': '',
    },
  },
  // add_cooking_step_dialog
  {
    '28vinp06': {
      'pt': 'Add Cooking Step',
      'en': '',
    },
  },
  // Miscellaneous
  {
    'e5oqu38o': {
      'pt': 'Não fique de fora das notificações de promoções',
      'en': '',
    },
    'oheq894w': {
      'pt': 'Aceite a localização para consultarmos seu CEP',
      'en': '',
    },
    'pza6rjc7': {
      'pt': '',
      'en': '',
    },
    'ovnkv2rb': {
      'pt': '',
      'en': '',
    },
    'vlizew7m': {
      'pt': '',
      'en': '',
    },
    'qpg0yuj0': {
      'pt': '',
      'en': '',
    },
    'cejmy8th': {
      'pt': '',
      'en': '',
    },
    'j7wmdjjz': {
      'pt': '',
      'en': '',
    },
    'hy3z75aa': {
      'pt': '',
      'en': '',
    },
    'b8h0wm9k': {
      'pt': '',
      'en': '',
    },
    'w0mivnbu': {
      'pt': '',
      'en': '',
    },
    '8fdhlb0r': {
      'pt': '',
      'en': '',
    },
    'putba95g': {
      'pt': '',
      'en': '',
    },
    'jboumtfv': {
      'pt': '',
      'en': '',
    },
    '0783puht': {
      'pt': '',
      'en': '',
    },
    'ohy4ycnt': {
      'pt': '',
      'en': '',
    },
    '1r6p0fj8': {
      'pt': '',
      'en': '',
    },
    'hvokofih': {
      'pt': '',
      'en': '',
    },
    'i8mwqgjd': {
      'pt': '',
      'en': '',
    },
    '6o42ztpc': {
      'pt': '',
      'en': '',
    },
    'odzsdbqc': {
      'pt': '',
      'en': '',
    },
    '9zmst53d': {
      'pt': '',
      'en': '',
    },
    '4pwaxvs2': {
      'pt': '',
      'en': '',
    },
    'a2398b96': {
      'pt': '',
      'en': '',
    },
    'i6fa2c8j': {
      'pt': '',
      'en': '',
    },
    'ymgfzqow': {
      'pt': '',
      'en': '',
    },
    '0ltkhe60': {
      'pt': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
