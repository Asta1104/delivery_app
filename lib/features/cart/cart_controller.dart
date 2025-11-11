import 'package:delivery_app/features/menu/menu_item.dart';
import 'package:flutter/material.dart';

class CartLine {
  final MenuItem item;
  int qty;
  CartLine({required this.item, this.qty = 1});
  int get total => item.price * qty;
}

// class CartItem {
//   final String id;        // uniq ต่อเมนู (เช่น ชื่อ + ราคา หรือไอดีจริงจาก backend)
//   final String name;      // ชื่อเมนู
//   final int unitPrice;    // ราคาต่อหน่วย
//   int qty;                // จำนวน

//   CartItem({
//     required this.id,
//     required this.name,
//     required this.unitPrice,
//     this.qty = 1,
//   });
// }

class CartController extends ChangeNotifier {
  final _lines = <CartLine>[];
  List<CartLine> get lines => _lines;

  // รวมเงินก่อน VAT
  int get subtotal => _lines.fold(0, (s, e) => s + e.total);
  // VAT 7%
  int get vat => (subtotal * 0.07).round();
  // รวมสุทธิ
  int get grandTotal => subtotal + vat;

  void add(MenuItem item) {
    final i = _lines.indexWhere((l) => l.item.id == item.id);
    if (i >= 0) {
      _lines[i].qty++;
    } else {
      _lines.add(CartLine(item: item));
    }
    notifyListeners();
  }

  void addMany(MenuItem item, int qty, {String? serveMode}) {
    final i = _lines.indexWhere((l) => l.item.id == item.id);
    if (i >= 0) {
      _lines[i].qty += qty;
    } else {
      _lines.add(CartLine(item: item, qty: qty));
    }
    notifyListeners();
  }

  void incAt(int index) {
    _lines[index].qty++;
    notifyListeners();
  }

  void decAt(int index) {
    _lines[index].qty--;
    if (_lines[index].qty <= 0) _lines.removeAt(index);
    notifyListeners();
  }

    void removeAt(int index) {
    _lines.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    notifyListeners();
  }
}
