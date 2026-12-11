import 'order_failure.dart';

/// Configuración inmutable del endpoint que consume la aplicación móvil.
///
/// La URL se inyecta en compilación con
/// `--dart-define=ORDERS_API_URL=https://...`. No se incluye un endpoint real
/// de respaldo: desplegar contra un entorno equivocado es peor que fallar de
/// forma explícita durante el arranque.
final class OrdersApiConfig {
  static const String environmentKey = 'ORDERS_API_URL';
  static const Duration defaultTimeout = Duration(seconds: 10);

  final Uri baseUri;
  final Duration timeout;

  const OrdersApiConfig({
    required this.baseUri,
    this.timeout = defaultTimeout,
  });

  /// Construye y valida la configuración usando el valor de compilación.
  ///
  /// Se permite HTTP únicamente para loopback, útil en un emulador o durante
  /// desarrollo local. Cualquier host remoto debe usar TLS.
  factory OrdersApiConfig.fromEnvironment({
    Duration timeout = defaultTimeout,
  }) {
    const configuredUrl = String.fromEnvironment(environmentKey);

    if (configuredUrl.trim().isEmpty) {
      throw const OrderValidationFailure(
        'Falta la URL base del servicio de pedidos. '
        'Defina ORDERS_API_URL mediante --dart-define.',
        field: environmentKey,
      );
    }

    final Uri parsedUri;
    try {
      parsedUri = Uri.parse(configuredUrl.trim());
    } on FormatException catch (error) {
      throw OrderValidationFailure(
        'La URL configurada para el servicio de pedidos no es válida.',
        field: environmentKey,
        rejectedValue: configuredUrl,
        cause: error,
      );
    }

    final config = OrdersApiConfig(baseUri: parsedUri, timeout: timeout);
    config.validate();
    return config;
  }

  factory OrdersApiConfig.validated({
    required Uri baseUri,
    Duration timeout = defaultTimeout,
  }) {
    final config = OrdersApiConfig(baseUri: baseUri, timeout: timeout);
    config.validate();
    return config;
  }

  /// URI completa de la operación de creación de pedidos.
  Uri get ordersUri => uriFor('/orders');

  /// Alias explícito para consumidores que nombran la operación y no el
  /// recurso. Ambos getters resuelven exactamente el mismo endpoint.
  Uri get createOrderUri => ordersUri;

  /// Resuelve una ruta conservando un posible stage del API, por ejemplo
  /// `https://host/prod` + `/orders` => `https://host/prod/orders`.
  Uri uriFor(String path) {
    validate();

    if (path.trim().isEmpty) {
      throw const OrderValidationFailure(
        'La ruta del recurso no puede estar vacía.',
        field: 'path',
      );
    }

    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final basePath = baseUri.path;

    String resolvedPath;
    if (basePath.isEmpty || basePath == '/') {
      resolvedPath = normalizedPath;
    } else {
      final prefix = basePath.endsWith('/')
          ? basePath.substring(0, basePath.length - 1)
          : basePath;
      resolvedPath = '$prefix$normalizedPath';
    }

    return baseUri.replace(
      path: resolvedPath,
      query: null,
      fragment: null,
    );
  }

  void validate() {
    if (!baseUri.hasScheme || baseUri.host.trim().isEmpty) {
      throw OrderValidationFailure(
        'La URI base debe ser absoluta e incluir un host.',
        field: environmentKey,
        rejectedValue: baseUri.toString(),
      );
    }

    final isHttps = baseUri.scheme.toLowerCase() == 'https';
    final isLocalHttp = baseUri.scheme.toLowerCase() == 'http' &&
        _isLoopback(baseUri.host);

    if (!isHttps && !isLocalHttp) {
      throw OrderValidationFailure(
        'El servicio remoto de pedidos debe usar HTTPS.',
        field: environmentKey,
        rejectedValue: baseUri.toString(),
      );
    }

    if (baseUri.userInfo.isNotEmpty) {
      throw OrderValidationFailure(
        'La URI base no debe contener credenciales.',
        field: environmentKey,
      );
    }

    if (timeout <= Duration.zero) {
      throw OrderValidationFailure(
        'El timeout del cliente debe ser mayor que cero.',
        field: 'timeout',
        rejectedValue: timeout,
      );
    }
  }

  static bool _isLoopback(String host) {
    final normalizedHost = host.toLowerCase();
    return normalizedHost == 'localhost' ||
        normalizedHost == '127.0.0.1' ||
        normalizedHost == '::1';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrdersApiConfig &&
            other.baseUri == baseUri &&
            other.timeout == timeout;
  }

  @override
  int get hashCode => Object.hash(baseUri, timeout);

  @override
  String toString() {
    return 'OrdersApiConfig(baseUri: $baseUri, timeout: $timeout)';
  }
}