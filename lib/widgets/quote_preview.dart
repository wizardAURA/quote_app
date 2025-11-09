// lib/widgets/quote_preview.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleapp/provider/quote_provider.dart';
import '../utils/formatters.dart';

class QuotePreview extends StatelessWidget {
  const QuotePreview({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<QuoteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quote Preview'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'QUOTE',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            if (provider.reference.isNotEmpty)
              Text(
                'Ref: ${provider.reference}',
                style: const TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
            const Divider(height: 32),

            // Client Info
            const Text(
              'Prepared For:',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            Text(
              provider.clientName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            Text(provider.clientAddress),
            const SizedBox(height: 24),

            // Line Items Table
            _buildItemsTable(context, provider),

            const Divider(height: 32),

            // Summary
            Align(
              alignment: Alignment.centerRight,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildSummaryRow(
                      'Subtotal:',
                      formatCurrency(provider.subtotal),
                    ),
                    _buildSummaryRow(
                      'Tax (${provider.taxMode.name}):',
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsTable(BuildContext context, QuoteProvider provider) {
    return Column(
      children: [
        // Table Header
        Container(
          color: Theme.of(context).colorScheme.surfaceVariant,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: const Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'Item',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  'Qty',
                  textAlign: TextAlign.right,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Rate',
                  textAlign: TextAlign.right,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Total',
                  textAlign: TextAlign.right,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        // Table Rows
        ...provider.items.map((item) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 0.5),
              ),
            ),
            child: Row(
              children: [
                Expanded(flex: 3, child: Text(item.name)),
                Expanded(
                  flex: 1,
                  child: Text(
                    item.quantity.toString(),
                    textAlign: TextAlign.right,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    formatCurrency(item.rate),
                    textAlign: TextAlign.right,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    formatCurrency(item.getTotal(provider.taxMode)),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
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
