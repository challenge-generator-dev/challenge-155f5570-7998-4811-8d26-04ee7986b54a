/// Fallo base de las operaciones de pedidos.
///
/// La jerarquía sellada permite que la capa de presentación decida la acción
/// de UI sin inspeccionar excepciones de red ni acoplarse al paquete HTTP.
sealed class OrderFailure implements Exception {
  final String message;
  final Object? cause;

  const OrderFailure(this.message, {this.cause});

  String get code => 'order_failure';

  @override
  String toString() {
    final base = '$runtimeType($code): $message';
    return cause == null ? base : '$base | cause: $cause';
  }
}

/// Datos locales o respuesta del servidor que no cumplen el contrato.
final class OrderValidationFailure extends OrderFailure {
  final String field;
  final Object? rejectedValue;

  const OrderValidationFailure(
    super.message, {
    this.field = 'order',
    this.rejectedValue,
    super.cause,
  });

  @override
  String get code => 'validation';

  bool get hasRejectedValue => rejectedValue != null;

  OrderValidationFailure copyWith({
    String? message,
    String? field,
    Object? rejectedValue,
    Object? cause,
  }) {
    return OrderValidationFailure(
      message ?? this.message,
      field: field ?? this.field,
      rejectedValue: rejectedValue ?? this.rejectedValue,
      cause: cause ?? this.cause,
    );
  }

  @override
  String toString() {
    return 'OrderValidationFailure(field: $field, message: $message, '
        'rejectedValue: $rejectedValue)';
  }
}

/// La operación superó el tiempo máximo configurado.
final class OrderTimeoutFailure extends OrderFailure {
  final Duration timeout;

  const OrderTimeoutFailure(
    super.message, {
    required this.timeout,
    super.cause,
  });

  @override
  String get code => 'timeout';

  int get timeoutInMillis => timeout.inMilliseconds;

  OrderTimeoutFailure copyWith({
    String? message,
    Duration? timeout,
    Object? cause,
  }) {
    return OrderTimeoutFailure(
      message ?? this.message,
      timeout: timeout ?? this.timeout,
      cause: cause ?? this.cause,
    );
  }

  @override
  String toString() {
    return 'OrderTimeoutFailure(timeout: $timeout, message: $message)';
  }
}

/// El servicio no pudo atender la solicitud o no fue posible alcanzarlo.
///
/// `retryable` expresa una recomendación del adaptador, no una política de
/// reintento automática. La capa de aplicación conserva el control sobre si
/// conviene volver a intentarlo y cómo informar al usuario.
final class OrderUnavailableFailure extends OrderFailure {
  final int? statusCode;
  final bool retryable;

  const OrderUnavailableFailure(
    super.message, {
    this.statusCode,
    this.retryable = true,
    super.cause,
  });

  @override
  String get code => 'unavailable';

  bool get hasHttpStatus => statusCode != null;

  bool get isServerError {
    final code = statusCode;
    return code != null && code >= 500 && code < 600;
  }

  OrderUnavailableFailure copyWith({
    String? message,
    int? statusCode,
    bool? retryable,
    Object? cause,
  }) {
    return OrderUnavailableFailure(
      message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
      retryable: retryable ?? this.retryable,
      cause: cause ?? this.cause,
    );
  }

  @override
  String toString() {
    return 'OrderUnavailableFailure(statusCode: $statusCode, '
        'retryable: $retryable, message: $message)';
  }
}

/// Alias semántico para consumidores que describen el fallo como
/// indisponibilidad del servicio en lugar de pedido no disponible.
typedef OrderServiceUnavailableFailure = OrderUnavailableFailure;