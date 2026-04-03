import 'dart:convert';
import 'dart:io';
import 'order.dart';

const String _ordersFilePath = 'data/orders.json';

Future<List<Order>> loadOrders() async {
  final file = File(_ordersFilePath);
  if (!await file.exists()) {
    await file.writeAsString('[]');
    return [];
  }
  final raw = await file.readAsString();
  final List<dynamic> jsonList = jsonDecode(raw);
  return jsonList.map((e) => Order.fromJson(e as Map<String, dynamic>)).toList();
}

Future<void> saveOrders(List<Order> orders) async {
  final file = File(_ordersFilePath);
  final jsonString = JsonEncoder.withIndent('  ').convert(
    orders.map((o) => o.toJson()).toList(),
  );
  await file.writeAsString(jsonString);
}

void displayOrders(List<Order> orders) {
  if (orders.isEmpty) {
    print('  (Không có đơn hàng nào)');
    return;
  }

  final border = '+----------+------------------------+----------+----------+----------+-------------------+';
  final header = '| Item     | ItemName               | Price    | Currency | Quantity | TotalPrice        |';
  print(border);
  print(header);
  print(border);

  for (var o in orders) {
    final row =
        '| ${o.item.padRight(8)} | ${o.itemName.padRight(22)} | ${o.price.toStringAsFixed(0).padLeft(8)} | ${o.currency.padRight(8)} | ${o.quantity.toString().padLeft(8)} | ${o.totalPrice.toStringAsFixed(2).padLeft(17)} |';
    print(row);
  }
  print(border);
  print('  Tổng số đơn: ${orders.length}');
}

Future<void> insertOrder(List<Order> orders, Order newOrder) async {
  orders.add(newOrder);
  await saveOrders(orders);
  print('  ✅ Đã thêm đơn hàng: ${newOrder.itemName} (${newOrder.item})');
}

List<Order> searchByItemName(List<Order> orders, String keyword) {
  final lower = keyword.toLowerCase();
  return orders.where((o) => o.itemName.toLowerCase().contains(lower)).toList();
}
