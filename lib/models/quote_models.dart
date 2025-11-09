enum TaxMode { exclusive, inclusive }

class LineItem {
  final String id;
  String name;
  double quantity;
  double rate;
  double discount;
  double taxPercent;

  LineItem({
    required this.id,
    this.name = '',
    this.quantity = 1.0,
    this.rate = 0.0,
    this.discount = 0.0,
    this.taxPercent = 0.0,
  });

  double getBasePrice(TaxMode mode) {
    final double discountedRate = rate - discount;
    if (mode == TaxMode.exclusive) {
      return discountedRate * quantity;
    } else {
      return (discountedRate * quantity) / (1 + (taxPercent / 100));
    }
  }

  double getTaxAmount(TaxMode mode) {
    final double basePrice = getBasePrice(mode);
    if (mode == TaxMode.exclusive) {
      return basePrice * (taxPercent / 100);
    } else {
      final double total = (rate - discount) * quantity;
      return total - basePrice;
    }
  }

  double getTotal(TaxMode mode) {
    if (mode == TaxMode.exclusive) {
      final double base = getBasePrice(mode);
      final double tax = getTaxAmount(mode);
      return base + tax;
    } else {
      return (rate - discount) * quantity;
    }
  }
}
