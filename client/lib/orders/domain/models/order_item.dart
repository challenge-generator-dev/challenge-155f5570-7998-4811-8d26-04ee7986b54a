import 'order_failure.dart';

/// Línea de pedido inmutable compartida por la solicitud y su representación
/// JSON.
///
/// `quantity` se modela como entero porque representa unidades discretas. Los
/// importes se conservan como `double` y la serialización mantiene los nombres
/// exactos del contrato: `sku`, `quantity` y `unitPrice`.
final class OrderItem {
  final String sku;
  final int quantity;
  final double unitPrice;

  const OrderItem({
    required this.sku,
    required this.quantity,
    required this.unitPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    final rawSku = json['sku'];
    if (rawSku is! String || rawSku.trim().isEmpty) {
      throw OrderValidationFailure(
        'El SKU del artículo es obligatorio.',
        field: 'sku',
        rejectedValue: rawSku,
      );
    }

    final rawQuantity = json['quantity'];
    final int quantity;
    if (rawQuantity is int) {
      quantity = rawQuantity;
    } else if (rawQuantity is num &&
        rawQuantity.isFinite &&
        rawQuantity == rawQuantity.roundToDouble()) {
      quantity = rawQuantity.toInt();
    } else {
      throw OrderValidationFailure(
        'La cantidad debe ser un número entero.',
        field: 'quantity',
        rejectedValue: rawQuantity,
      );
    }

    final rawUnitPrice = json['unitPrice'];
    if (rawUnitPrice is! num) {
      throw OrderValidationFailure(
        'El precio unitario debe ser numérico.',
        field: 'unitPrice',
        rejectedValue: rawUnitPrice,
      );
    }

    final item = OrderItem(
      sku: rawSku,
      quantity: quantity,
      unitPrice: rawUnitPrice.toDouble(),
    );
    item._validate();
    return item;
  }

  Map<String, dynamic> toJson() {
    _validate();
    return <String, dynamic>{
      'sku': sku,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  double get subtotal => quantity * unitPrice;

  OrderItem copyWith({
    String? sku,
    int? quantity,
    double? unitPrice,
  }) {
    return OrderItem(
      sku: sku ?? this.sku,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  void _validate() {
    if (sku.trim().isEmpty) {
      throw OrderValidationFailure(
        'El SKU del artículo es obligatorio.',
        field: 'sku',
        rejectedValue: sku,
      );
    }
    if (quantity <= 0) {
      throw OrderValidationFailure(
        'La cantidad debe ser mayor que cero.',
        field: 'quantity',
        rejectedValue: quantity,
      );
    }
    if (!unitPrice.isFinite || unitPrice < 0) {
      throw OrderValidationFailure(
        'El precio unitario debe ser finito y no negativo.',
        field: 'unitPrice',
        rejectedValue: unitPrice,
      );
    }
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderItem &&
            other.sku == sku &&
            other.quantity == quantity &&
            other.unitPrice == unitPrice;
  }

  @override
  int get hashCode => Object.hash(sku, quantity, unitPrice);

  @override
  String toString() {
    return 'OrderItem(sku: $sku, quantity: $quantity, '
        'unitPrice: $unitPrice)';
  }
}