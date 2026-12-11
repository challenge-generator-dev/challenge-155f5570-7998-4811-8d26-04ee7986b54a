import 'order_failure.dart';
import 'order_item.dart';

/// Cuerpo de la operación `POST /orders`.
///
/// `total` se envía como un dato del contrato y no se recalcula a partir de
/// las líneas: un backend puede incorporar impuestos, descuentos o costes de
/// envío que no forman parte de este modelo. La validación comprueba su forma,
/// pero deja las reglas comerciales al servicio dueño del pedido.
final class CreateOrderRequest {
  final String customerId;
  final List<OrderItem> items;
  final double total;
  final String? notes;

  const CreateOrderRequest({
    required this.customerId,
    required this.items,
    required this.total,
    this.notes,
  });

  factory CreateOrderRequest.fromJson(Map<String, dynamic> json) {
    final rawCustomerId = json['customerId'];
    if (rawCustomerId is! String || rawCustomerId.trim().isEmpty) {
      throw OrderValidationFailure(
        'El identificador del cliente es obligatorio.',
        field: 'customerId',
        rejectedValue: rawCustomerId,
      );
    }

    final rawItems = json['items'];
    if (rawItems is! List || rawItems.isEmpty) {
      throw OrderValidationFailure(
        'El pedido debe contener al menos un artículo.',
        field: 'items',
        rejectedValue: rawItems,
      );
    }

    final parsedItems = <OrderItem>[];
    for (var index = 0; index < rawItems.length; index++) {
      final rawItem = rawItems[index];
      if (rawItem is Map<String, dynamic>) {
        parsedItems.add(OrderItem.fromJson(rawItem));
      } else if (rawItem is Map) {
        parsedItems.add(
          OrderItem.fromJson(Map<String, dynamic>.from(rawItem)),
        );
      } else {
        throw OrderValidationFailure(
          'La línea ${index + 1} no tiene formato de objeto JSON.',
          field: 'items[$index]',
          rejectedValue: rawItem,
        );
      }
    }

    final rawTotal = json['total'];
    if (rawTotal is! num) {
      throw OrderValidationFailure(
        'El total del pedido debe ser numérico.',
        field: 'total',
        rejectedValue: rawTotal,
      );
    }

    final rawNotes = json['notes'];
    if (rawNotes != null && rawNotes is! String) {
      throw OrderValidationFailure(
        'Las notas del pedido deben ser texto.',
        field: 'notes',
        rejectedValue: rawNotes,
      );
    }

    final request = CreateOrderRequest(
      customerId: rawCustomerId,
      items: List<OrderItem>.unmodifiable(parsedItems),
      total: rawTotal.toDouble(),
      notes: rawNotes as String?,
    );
    request._validate();
    return request;
  }

  Map<String, dynamic> toJson() {
    _validate();

    return <String, dynamic>{
      'customerId': customerId,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'total': total,
      if (notes != null) 'notes': notes,
    };
  }

  double get itemsSubtotal {
    return items.fold<double>(
      0,
      (accumulated, item) => accumulated + item.subtotal,
    );
  }

  CreateOrderRequest copyWith({
    String? customerId,
    List<OrderItem>? items,
    double? total,
    String? notes,
    bool clearNotes = false,
  }) {
    return CreateOrderRequest(
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
      total: total ?? this.total,
      notes: clearNotes ? null : notes ?? this.notes,
    );
  }

  void _validate() {
    if (customerId.trim().isEmpty) {
      throw OrderValidationFailure(
        'El identificador del cliente es obligatorio.',
        field: 'customerId',
        rejectedValue: customerId,
      );
    }

    if (items.isEmpty) {
      throw OrderValidationFailure(
        'El pedido debe contener al menos un artículo.',
        field: 'items',
        rejectedValue: items,
      );
    }

    if (!total.isFinite || total < 0) {
      throw OrderValidationFailure(
        'El total debe ser finito y no negativo.',
        field: 'total',
        rejectedValue: total,
      );
    }

    for (var index = 0; index < items.length; index++) {
      try {
        items[index].toJson();
      } on OrderValidationFailure catch (failure) {
        throw OrderValidationFailure(
          'La línea ${index + 1} no es válida: ${failure.message}',
          field: 'items[$index].${failure.field}',
          rejectedValue: failure.rejectedValue,
          cause: failure,
        );
      }
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! CreateOrderRequest ||
        other.customerId != customerId ||
        other.total != total ||
        other.notes != notes ||
        other.items.length != items.length) {
      return false;
    }

    for (var index = 0; index < items.length; index++) {
      if (other.items[index] != items[index]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    return Object.hash(
      customerId,
      Object.hashAll(items),
      total,
      notes,
    );
  }

  @override
  String toString() {
    return 'CreateOrderRequest(customerId: $customerId, '
        'items: ${items.length}, total: $total)';
  }
}