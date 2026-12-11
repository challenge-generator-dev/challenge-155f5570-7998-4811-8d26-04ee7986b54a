/// Contrato mínimo de salida HTTP para el adaptador de pedidos.
///
/// La implementación puede usar `package:http`, un cliente corporativo o un
/// doble de pruebas. Los errores de socket y cancelación se propagan tal cual;
/// su traducción a [OrderFailure] pertenece al adaptador que invoca el puerto.
abstract interface class OrdersTransport {
  Future<OrdersTransportResponse> send(OrdersTransportRequest request);
}

/// Petición HTTP inmutable, sin dependencias de Flutter ni de AWS.
///
/// El cuerpo ya debe estar serializado como JSON. Las cabeceras se exponen
/// como mapa para que el adaptador pueda añadir identificadores de correlación
/// sin acoplar el dominio a una librería de red concreta.
final class OrdersTransportRequest {
  static const String postMethod = 'POST';

  static const Map<String, String> jsonHeaders = <String, String>{
    'accept': 'application/json',
    'content-type': 'application/json; charset=utf-8',
  };

  final String method;
  final Uri uri;
  final Map<String, String> headers;
  final String body;

  const OrdersTransportRequest({
    required this.uri,
    required this.body,
    this.method = postMethod,
    this.headers = jsonHeaders,
  }) : assert(method != '');

  bool get hasBody => body.isNotEmpty;

  String? header(String name) {
    final normalizedName = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == normalizedName) {
        return entry.value;
      }
    }
    return null;
  }

  OrdersTransportRequest copyWith({
    String? method,
    Uri? uri,
    Map<String, String>? headers,
    String? body,
  }) {
    return OrdersTransportRequest(
      method: method ?? this.method,
      uri: uri ?? this.uri,
      headers: headers ?? this.headers,
      body: body ?? this.body,
    );
  }

  @override
  String toString() => 'OrdersTransportRequest(method: $method, uri: $uri)';
}

/// Respuesta HTTP normalizada que necesita el adaptador para decidir el
/// resultado de la operación.
///
/// Un estado fuera del rango 2xx no se convierte aquí en excepción: primero se
/// conserva el código y el cuerpo para que el adaptador pueda distinguir una
/// validación rechazada, una indisponibilidad temporal u otro fallo.
final class OrdersTransportResponse {
  final int statusCode;
  final String body;
  final Map<String, String> headers;

  const OrdersTransportResponse({
    required this.statusCode,
    required this.body,
    this.headers = const <String, String>{},
  });

  bool get isSuccessful => statusCode >= 200 && statusCode < 300;

  bool get isClientError => statusCode >= 400 && statusCode < 500;

  bool get isServerError => statusCode >= 500 && statusCode < 600;

  bool get hasBody => body.trim().isNotEmpty;

  String? header(String name) {
    final normalizedName = name.toLowerCase();
    for (final entry in headers.entries) {
      if (entry.key.toLowerCase() == normalizedName) {
        return entry.value;
      }
    }
    return null;
  }

  @override
  String toString() {
    return 'OrdersTransportResponse(statusCode: $statusCode, '
        'bodyLength: ${body.length})';
  }
}