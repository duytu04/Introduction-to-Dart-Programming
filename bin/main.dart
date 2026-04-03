import 'dart:io';
import '../lib/order.dart';
import '../lib/order_service.dart';

void main() async {
  print('');
  print('╔══════════════════════════════════════════════╗');
  print('║     ORDER MANAGEMENT SYSTEM - SET01         ║');
  print('║     Introduction to Dart Programming        ║');
  print('╚══════════════════════════════════════════════╝');
  print('');

  final orders = await loadOrders();

  bool running = true;
  while (running) {
    _printMenu();
    final choice = stdin.readLineSync()?.trim() ?? '';

    switch (choice) {
      case '1':
        print('\n📋 DANH SÁCH ĐƠN HÀNG:');
        displayOrders(orders);
        print('');

      case '2':
        print('\n➕ THÊM ĐƠN HÀNG MỚI:');
        final newOrder = _inputOrder();
        if (newOrder != null) {
          await insertOrder(orders, newOrder);
        }
        print('');

      case '3':
        print('\n🔍 TÌM KIẾM THEO TÊN SẢN PHẨM:');
        stdout.write('  Nhập tên sản phẩm cần tìm: ');
        final keyword = stdin.readLineSync()?.trim() ?? '';
        if (keyword.isEmpty) {
          print('  ⚠️  Vui lòng nhập từ khóa tìm kiếm.');
        } else {
          final results = searchByItemName(orders, keyword);
          if (results.isEmpty) {
            print('  ❌ Không tìm thấy đơn hàng nào khớp với "$keyword".');
          } else {
            print('  ✅ Tìm thấy ${results.length} đơn hàng:');
            displayOrders(results);
          }
        }
        print('');

      case '0':
        running = false;
        print('\n👋 Tạm biệt! Đã lưu dữ liệu.');

      default:
        print('\n  ⚠️  Lựa chọn không hợp lệ. Vui lòng chọn lại.\n');
    }
  }
}

void _printMenu() {
  print('─────────────────────────────────────────────');
  print('  MENU:');
  print('  [1] Xem tất cả đơn hàng');
  print('  [2] Thêm đơn hàng mới');
  print('  [3] Tìm kiếm đơn hàng theo tên');
  print('  [0] Thoát');
  print('─────────────────────────────────────────────');
  stdout.write('  Chọn: ');
}

Order? _inputOrder() {
  try {
    stdout.write('  Item code (vd: A1005): ');
    final item = stdin.readLineSync()?.trim() ?? '';

    stdout.write('  Item name (vd: iPhone 15 Pro): ');
    final itemName = stdin.readLineSync()?.trim() ?? '';

    stdout.write('  Price (vd: 1200): ');
    final priceStr = stdin.readLineSync()?.trim() ?? '';
    final price = double.tryParse(priceStr);

    stdout.write('  Currency (vd: USD): ');
    final currency = stdin.readLineSync()?.trim() ?? 'USD';

    stdout.write('  Quantity (vd: 1): ');
    final qtyStr = stdin.readLineSync()?.trim() ?? '';
    final quantity = int.tryParse(qtyStr);

    if (item.isEmpty || itemName.isEmpty || price == null || price <= 0 || quantity == null || quantity <= 0) {
      print('  ❌ Dữ liệu không hợp lệ. Vui lòng nhập lại.');
      return null;
    }

    return Order(
      item: item,
      itemName: itemName,
      price: price,
      currency: currency.isEmpty ? 'USD' : currency,
      quantity: quantity,
    );
  } catch (e) {
    print('  ❌ Lỗi nhập liệu: $e');
    return null;
  }
}
