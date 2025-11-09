// lib/screens/quote_builder_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleapp/provider/quote_provider.dart';
import '../widgets/client_info_form.dart';
import '../widgets/line_item_list.dart';
import '../widgets/quote_preview.dart';
import '../widgets/quote_summary.dart';

class QuoteBuilderScreen extends StatelessWidget {
  const QuoteBuilderScreen({super.key});

  void _showPreview(BuildContext context) {
    // The provider is already available in the context
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          child: const QuotePreview(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<QuoteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Quote Builder'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Preview Button
          IconButton(
            icon: const Icon(Icons.preview),
            tooltip: 'Preview Quote',
            onPressed: () => _showPreview(context),
          ),
          // Send Button (Bonus)
          IconButton(
            icon: const Icon(Icons.send),
            tooltip: 'Send Quote',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Simulating sending quote...'),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Client Info Section ---
              const Text(
                'Client Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const ClientInfoForm(),
              const Divider(height: 32),

              // --- Line Items Section ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Line Items',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  FilledButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Add Item'),
                    onPressed: () {
                      provider.addLineItem();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const LineItemList(),

              const Divider(height: 32),

              // --- Summary Section ---
              const Text(
                'Quote Summary',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const QuoteSummary(),
            ],
          ),
        ),
      ),
    );
  }
}
