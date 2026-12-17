import 'dart:io' show HttpException;

import 'package:boutique/services/product_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('fetchAll convertit le JSON en produits', () async {
    final client = MockClient((_) async => http.Response(
          '[{"id":1,"title":"Sac","price":35,"category":"bags",'
          '"image":"","rating":{"rate":4.5,"count":10}}]',
          200,
        ));

    final produits = await ProductApi(client: client).fetchAll();

    expect(produits.single.price, 35.0);
    expect(produits.single.rate, 4.5);
  });

  test('fetchAll lève une HttpException si statut 500', () {
    final api = ProductApi(
      client: MockClient((_) async => http.Response('', 500)),
    );
    expect(api.fetchAll(), throwsA(isA<HttpException>()));
  });
}
