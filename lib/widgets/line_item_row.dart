// lib/widgets/line_item_row.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/quote_models.dart';
import 'package:simpleapp/provider/quote_provider.dart';
import '../utils/formatters.dart';

class LineItemRow extends StatefulWidget {
  final LineItem item;
  const LineItemRow({super.key, required this.item});

  @override
  State<LineItemRow> createState() => _LineItemRowState();
}

class _LineItemRowState extends State<LineItemRow> {
  // Local controllers for each field
  late final TextEditingController _nameController;
  late final TextEditingController _qtyController;
  late final TextEditingController _rateController;
  late final TextEditingController _discountController;
  late final TextEditingController _taxController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item.name);
    _qtyController = TextEditingController(
      text: widget.item.quantity.toString(),
    );
    _rateController = TextEditingController(text: widget.item.rate.toString());
    _discountController = TextEditingController(
      text: widget.item.discount.toString(),
    );
    _taxController = TextEditingController(
      text: widget.item.taxPercent.toString(),
    );

    // Add listeners to update the provider
    _nameController.addListener(_onChanged);
    _qtyController.addListener(_onChanged);
    _rateController.addListener(_onChanged);
    _discountController.addListener(_onChanged);
    _taxController.addListener(_onChanged);
  }

  void _onChanged() {
    context.read<QuoteProvider>().updateLineItem(
      widget.item.id,
      name: _nameController.text,
      quantity: double.tryParse(_qtyController.text) ?? 0.0,
      rate: double.tryParse(_rateController.text) ?? 0.0,
      discount: double.tryParse(_discountController.text) ?? 0.0,
      taxPercent: double.tryParse(_taxController.text) ?? 0.0,
    );
  }

  @override
  void dispose() {
    // Remove listeners to prevent memory leaks
    _nameController.removeListener(_onChanged);
    _qtyController.removeListener(_onChanged);
    _rateController.removeListener(_onChanged);
    _discountController.removeListener(_onChanged);
    _taxController.removeListener(_onChanged);

    // Dispose controllers
    _nameController.dispose();
    _qtyController.dispose();
    _rateController.dispose();
    _discountController.dispose();
    _taxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use a LayoutBuilder to make the row responsive
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Check if we have enough space for a wide layout
            bool isWide = constraints.maxWidth > 700;
            return isWide
                ? _buildWideLayout(context)
                : _buildNarrowLayout(context);
          },
        ),
      ),
    );
  }

  // Layout for wide screens (desktops, tablets)
  Widget _buildWideLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _buildTextField(_nameController, 'Product/Service Name'),
        ),
        const SizedBox(width: 8),
        Expanded(flex: 1, child: _buildTextField(_qtyController, 'Qty')),
        const SizedBox(width: 8),
        Expanded(flex: 1, child: _buildTextField(_rateController, 'Rate')),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: _buildTextField(_discountController, 'Discount'),
        ),
        const SizedBox(width: 8),
        Expanded(flex: 1, child: _buildTextField(_taxController, 'Tax %')),
        const SizedBox(width: 8),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildTotalText(context),
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                context.read<QuoteProvider>().removeLineItem(widget.item.id);
              },
            ),
          ],
        ),
      ],
    );
  }

  // Layout for narrow screens (phones)
  Widget _buildNarrowLayout(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildTextField(_nameController, 'Product/Service Name'),
            ),
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                context.read<QuoteProvider>().removeLineItem(widget.item.id);
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildTextField(_qtyController, 'Qty')),
            const SizedBox(width: 8),
            Expanded(child: _buildTextField(_rateController, 'Rate')),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildTextField(_discountController, 'Discount')),
            const SizedBox(width: 8),
            Expanded(child: _buildTextField(_taxController, 'Tax %')),
          ],
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: _buildTotalText(context),
        ),
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: (label == 'Product/Service Name')
          ? TextInputType.text
          : const TextInputType.numberWithOptions(decimal: true),
    );
  }

  // This widget listens to the provider to show the real-time total
  Widget _buildTotalText(BuildContext context) {
    return Consumer<QuoteProvider>(
      builder: (context, provider, child) {
        // Find the matching item in the provider's list
        final item = provider.items.firstWhere((i) => i.id == widget.item.id);
        final total = item.getTotal(provider.taxMode);
        return Padding(
          padding: const EdgeInsets.only(top: 8.0, right: 8.0),
          child: Text(
            formatCurrency(total),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        );
      },
    );
  }
}
