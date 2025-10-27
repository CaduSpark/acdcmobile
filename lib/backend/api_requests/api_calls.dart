import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class FreteValorPACCall {
  static Future<ApiCallResponse> call({
    String? cepDestino = '',
  }) async {
    final ffApiRequestBody = '''
{
  "idLote": "1",
  "parametrosProduto": [
    {
      "coProduto": "03298, 03298",
      "nuContrato": "9912416931",
      "nuDR": "20",
      "nuRequisicao": "REQ0001",
      "cepOrigem": "38025430",
      "cepDestino": "${escapeStringForJson(cepDestino)}",
      "psObjeto": "5",
      "tpObjeto": "2",
      "comprimento": "3",
      "largura": "5",
      "altura": "1",
      "vlDeclarado": "33.88",
      "servicosAdicionais": [
        "064"
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'FreteValorPAC',
      apiUrl: 'https://api.correios.com.br/preco/v1/nacional/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'Bearer cws-ch1_6ekm4SdOElRZrWtUEo6YWNkY2NvbXBvbmVudGVzOjk5MTI0MTY5MzE_MTpCejA6bY7rMgpQd6LwDJr',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? valorPAC(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].pcFinal''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
