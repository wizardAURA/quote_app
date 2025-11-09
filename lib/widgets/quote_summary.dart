// lib/widgets/quote_summary.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/quote_models.dart';
import 'package:simpleapp/provider/quote_provider.dart';
import '../utils/formatters.dart';

class QuoteSummary extends StatelessWidget {
  const QuoteSummary({super.key});

  @override
  Widget build(BuildContext context) {
    // Consumer widget rebuilds only this part when data changes
    return Consumer<QuoteProvider>(
      builder: (context, provider, child) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // --- Tax Mode Dropdown (Bonus) ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Tax Calculation:'),
                    DropdownButton<TaxMode>(
                      value: provider.taxMode,
                      items: const [
                        DropdownMenuItem(
                          value: TaxMode.exclusive,
                          child: Text('Exclusive (Tax added)'),
                        ),
                        DropdownMenuItem(
                          value: TaxMode.inclusive,
                          child: Text('Inclusive (Tax included)'),
                        ),
                      ],
                      onChanged: (TaxMode? newValue) {
                        if (newValue != null) {
                          provider.setTaxMode(newValue);
                        }
                      },
                    ),
                  ],
                ),
                const Divider(height: 24),
                // --- Totals ---
                _buildSummaryRow(
                  'Subtotal:',
                  formatCurrency(provider.subtotal),
                ),
                _buildSummaryRow(
                  'Total Tax:',
                  formatCurrency(provider.totalTax),
                ),
                const Divider(),
                _buildSummaryRow(
                  'GRAND TOTAL:',
                  formatCurrency(provider.grandTotal),
                  isTotal: true,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummaryRow(String label, String amount, {bool isTotal = false}) {
    final style = TextStyle(
      fontSize: isTotal ? 18 : 16,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(amount, style: style),
        ],
      ),
    );
  }
}
