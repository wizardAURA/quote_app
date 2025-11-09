import 'package:flutter/material.dart';
import '../models/quote_models.dart';
import 'package:uuid/uuid.dart';

class QuoteProvider extends ChangeNotifier {
  String clientName = '';
  String clientAddress = '';
  String reference = '';

  List<LineItem> items = [];
  TaxMode taxMode = TaxMode.exclusive;

  void updateClientInfo({String? name, String? address, String? ref}) {
    clientName = name ?? clientName;
    clientAddress = address ?? clientAddress;
    reference = ref ?? reference;
  }

  void setTaxMode(TaxMode mode) {
    if (taxMode != mode) {
      taxMode = mode;
      notifyListeners();
    }
  }

  void addLineItem() {
    items.add(LineItem(id: const Uuid().v4(), quantity: 1));
    notifyListeners();
  }

  void removeLineItem(String id) {
    items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void updateLineItem(
    String id, {
    String? name,
    double? quantity,
    double? rate,
    double? discount,
    double? taxPercent,
  }) {
    try {
      final index = items.indexWhere((item) => item.id == id);
      if (index != -1) {
        final item = items[index];
        item.name = name ?? item.name;
        item.quantity = quantity ?? item.quantity;
        item.rate = rate ?? item.rate;
        item.discount = discount ?? item.discount;
        item.taxPercent = taxPercent ?? item.taxPercent;
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error updating line item: $e");
    }
  }

  double get subtotal {
    return items.fold(0.0, (sum, item) => sum + item.getBasePrice(taxMode));
  }

  double get totalTax {
    return items.fold(0.0, (sum, item) => sum + item.getTaxAmount(taxMode));
  }

  double get grandTotal {
    return items.fold(0.0, (sum, item) => sum + item.getTotal(taxMode));
  }
}
