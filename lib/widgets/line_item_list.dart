// lib/widgets/line_item_list.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleapp/provider/quote_provider.dart';
import 'line_item_row.dart';

class LineItemList extends StatelessWidget {
  const LineItemList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuoteProvider>(
      builder: (context, provider, child) {
        if (provider.items.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Text('No items added yet. Click "Add Item" to start.'),
            ),
          );
        }

        // Using Column + map is fine for lists that won't exceed ~50-100 items.
        // For larger lists, use ListView.builder.
        return Column(
          children: provider.items.map((item) {
            return LineItemRow(
              key: ValueKey(item.id), // Important for stateful list items
              item: item,
            );
          }).toList(),
        );
      },
    );
  }
}
