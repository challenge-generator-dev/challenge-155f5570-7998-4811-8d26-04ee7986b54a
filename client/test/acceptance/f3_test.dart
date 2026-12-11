import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../../lib/orders/data/orders_api_client.dart';
import '../../lib/orders/domain/models/create_order_request.dart';
import '../../lib/orders/domain/models/order_failure.dart';
import '../../lib/orders/domain/models/order_item.dart';
import '../../lib/orders/domain/models/orders_api_config.dart';
import '../../lib/orders/domain/ports/orders_transport.dart';

class _FakeOrdersTransport implements OrdersTransport {
  final Future<OrdersTransportResponse> Function(
    OrdersTransportRequest request,
  ) onSend;

  final List<OrdersTransportRequest> sentRequests =
      <OrdersTransportRequest>[];

  _FakeOrdersTransport(this.onSend);

  @override
  Future<OrdersTransportResponse> send(OrdersTransportRequest request) {
    sentRequests.add(request);
    return onSend(request);
  }
}

CreateOrderRequest _validRequest() {
  return const CreateOrderRequest(
    customerId: 'customer-42',
    items: <OrderItem>[
      OrderItem(sku: 'SKU-COFFEE-01', quantity: 2, unitPrice: 12.5),
    ],
    total: 25.0,
    notes: 'Entregar en portería',
  );
}

void main() {
  final config = OrdersApiConfig(
    baseUri: Uri.parse('https://orders.example.com'),
    timeout: const Duration(seconds: 2),
  );

  group('OrdersApiClient', () {
    test('f3_cliente_crea_pedido_y_decodifica_recibo', () async {
      final transport = _FakeOrdersTransport((request) async {
        return OrdersTransportResponse(
          statusCode: 201,
          body: jsonEncode(<String, dynamic>{
            'orderId': 'order-789',
            'status': 'confirmed',
            'createdAt': '2026-01-15T10:30:00Z',
          }),
          headers: const <String, String>{
            'content-type': 'application/json',
          },
        );
      });
      final client = OrdersApiClient(transport: transport, config: config);
      final request = _validRequest();

      final receipt = await client.createOrder(request);

      expect(receipt.orderId, 'order-789');
      expect(receipt.status, 'confirmed');
      expect(receipt.createdAt, '2026-01-15T10:30:00Z');
      expect(receipt.isAccepted, isTrue);

      expect(transport.sentRequests, hasLength(1));
      final sent = transport.sentRequests.single;
      expect(sent.method, 'POST');
      expect(sent.uri, config.createOrderUri);
      expect(sent.uri.path, endsWith('/orders'));
      expect(sent.header('content-type'), contains('application/json'));
      expect(jsonDecode(sent.body), request.toJson());
    });

    test('f3_cliente_mapea_validacion_400', () async {
      final transport = _FakeOrdersTransport((request) async {
        return OrdersTransportResponse(
          statusCode: 400,
          body: jsonEncode(<String, dynamic>{
            'message': 'La cantidad debe ser mayor que cero.',
            'field': 'quantity',
            'rejectedValue': 0,
          }),
          headers: const <String, String>{
            'content-type': 'application/json',
          },
        );
      });
      final client = OrdersApiClient(transport: transport, config: config);

      try {
        await client.createOrder(_validRequest());
        fail('Se esperaba una OrderValidationFailure.');
      } on OrderValidationFailure catch (failure) {
        expect(failure.field, 'quantity');
        expect(failure.message, 'La cantidad debe ser mayor que cero.');
        expect(failure.rejectedValue, 0);
      }

      expect(transport.sentRequests, hasLength(1));
    });

    test('f3_cliente_mapea_timeout_sin_reintento_oculto', () async {
      final transport = _FakeOrdersTransport((request) async {
        throw TimeoutException(
          'El transporte agotó el tiempo de espera.',
          config.timeout,
        );
      });
      final client = OrdersApiClient(transport: transport, config: config);

      try {
        await client.createOrder(_validRequest());
        fail('Se esperaba una OrderTimeoutFailure.');
      } on OrderTimeoutFailure catch (failure) {
        expect(failure.timeout, config.timeout);
        expect(failure.cause, isA<TimeoutException>());
      }

      expect(transport.sentRequests, hasLength(1));
    });
  });
}