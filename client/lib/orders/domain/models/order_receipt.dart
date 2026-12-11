import 'order_failure.dart';

/// Confirmación mínima devuelta por el backend después de crear un pedido.
///
/// `createdAt` conserva el valor ISO-8601 recibido para no perder precisión ni
/// zona horaria durante una serialización posterior. Quien necesite operar con
/// fechas puede usar [createdAtDate], que devuelve `null` si el servidor envía
/// un formato no reconocido.
final class OrderReceipt {
  final String orderId;
  final String status;
  final String createdAt;

  const OrderReceipt({
    required this.orderId,
    required this.status,
    required this.createdAt,
  });

  factory OrderReceipt.fromJson(Map<String, dynamic> json) {
    final rawOrderId = json['orderId'];
    if (rawOrderId is! String || rawOrderId.trim().isEmpty) {
      throw OrderValidationFailure(
        'La respuesta no contiene un orderId válido.',
        field: 'orderId',
        rejectedValue: rawOrderId,
      );
    }

    final rawStatus = json['status'];
    if (rawStatus is! String || rawStatus.trim().isEmpty) {
      throw OrderValidationFailure(
        'La respuesta no contiene un estado de pedido válido.',
        field: 'status',
        rejectedValue: rawStatus,
      );
    }

    final rawCreatedAt = json['createdAt'];
    if (rawCreatedAt is! String || rawCreatedAt.trim().isEmpty) {
      throw OrderValidationFailure(
        'La respuesta no contiene la fecha de creación del pedido.',
        field: 'createdAt',
        rejectedValue: rawCreatedAt,
      );
    }

    return OrderReceipt(
      orderId: rawOrderId,
      status: rawStatus,
      createdAt: rawCreatedAt,
    );
  }

  DateTime? get createdAtDate => DateTime.tryParse(createdAt);

  bool get isAccepted {
    final normalizedStatus = status.trim().toUpperCase();
    return normalizedStatus == 'ACCEPTED' ||
        normalizedStatus == 'CONFIRMED' ||
        normalizedStatus == 'CREATED';
  }

  bool get isPending => status.trim().toUpperCase() == 'PENDING';

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'orderId': orderId,
      'status': status,
      'createdAt': createdAt,
    };
  }

  OrderReceipt copyWith({
    String? orderId,
    String? status,
    String? createdAt,
  }) {
    return OrderReceipt(
      orderId: orderId ?? this.orderId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderReceipt &&
            other.orderId == orderId &&
            other.status == status &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(orderId, status, createdAt);

  @override
  String toString() {
    return 'OrderReceipt(orderId: $orderId, status: $status, '
        'createdAt: $createdAt)';
  }
}