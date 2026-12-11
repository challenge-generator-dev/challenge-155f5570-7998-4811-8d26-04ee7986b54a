import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart';

import 'orders/data/orders_api_client.dart';
import 'orders/domain/models/orders_api_config.dart';
import 'orders/domain/ports/orders_transport.dart';

// Punto de entrada. La configuracion de la API (URI base y timeout) se toma de
// --dart-define=ORDERS_API_URL y se monta aqui: el cliente de pedidos recibe la
// configuracion por constructor y el resto de la app la consume desde el arbol.
void main() {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        debugPrint('Flutter framework error: ${details.exceptionAsString()}');
      };

      PlatformDispatcher.instance.onError =
          (Object error, StackTrace stack) {
        debugPrint('Uncaught platform error: $error');
        debugPrintStack(stackTrace: stack);
        return true;
      };

      final OrdersApiConfig config = OrdersApiConfig.fromEnvironment();
      final OrdersApiClient client = OrdersApiClient(
        transport: _HttpOrdersTransport(
          httpClient: HttpClient()..connectionTimeout = config.timeout,
          timeout: config.timeout,
        ),
        config: config,
      );

      runApp(OrdersApp(config: config, client: client));
    },
    (Object error, StackTrace stack) {
      debugPrint('Uncaught zone error: $error');
      debugPrintStack(stackTrace: stack);
    },
  );
}

// Adaptador de salida que ejecuta las solicitudes HTTP reales usando dart:io.
// No contiene credenciales: la URI base llega por configuracion publica.
final class _HttpOrdersTransport implements OrdersTransport {
  final HttpClient _httpClient;
  final Duration _timeout;

  _HttpOrdersTransport({
    required HttpClient httpClient,
    required Duration timeout,
  })  : _httpClient = httpClient,
        _timeout = timeout;

  @override
  Future<OrdersTransportResponse> send(OrdersTransportRequest request) {
    return _execute(request).timeout(_timeout);
  }

  Future<OrdersTransportResponse> _execute(
    OrdersTransportRequest request,
  ) async {
    final HttpClientRequest httpRequest =
        await _httpClient.openUrl(request.method, request.uri);

    request.headers.forEach((String name, String value) {
      httpRequest.headers.set(name, value);
    });

    if (request.hasBody) {
      httpRequest.write(request.body);
    }

    final HttpClientResponse httpResponse = await httpRequest.close();
    final String body = await utf8.decodeStream(httpResponse);

    final Map<String, String> headers = <String, String>{};
    httpResponse.headers.forEach((String name, List<String> values) {
      headers[name] = values.join(', ');
    });

    return OrdersTransportResponse(
      statusCode: httpResponse.statusCode,
      body: body,
      headers: headers,
    );
  }
}

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key, this.config, this.client});

  static const Color _seedColor = Color(0xFF1565C0);

  final OrdersApiConfig? config;
  final OrdersApiClient? client;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orders',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: OrdersHomePage(config: config, client: client),
    );
  }
}

class OrdersHomePage extends StatelessWidget {
  const OrdersHomePage({super.key, this.config, this.client});

  final OrdersApiConfig? config;
  final OrdersApiClient? client;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final OrdersApiConfig? currentConfig = config;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.receipt_long_outlined,
                  size: 64,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Orders app running',
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Application entry point ready. Feature screens are built '
                  'on top of the orders domain and data layers.',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                if (currentConfig != null) ...<Widget>[
                  const SizedBox(height: 16),
                  Text(
                    'POST ${currentConfig.createOrderUri}',
                    style: theme.textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}