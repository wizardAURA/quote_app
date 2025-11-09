// lib/widgets/client_info_form.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpleapp/provider/quote_provider.dart';

class ClientInfoForm extends StatefulWidget {
  const ClientInfoForm({super.key});

  @override
  State<ClientInfoForm> createState() => _ClientInfoFormState();
}

class _ClientInfoFormState extends State<ClientInfoForm> {
  // Use local controllers to avoid rebuilding on every keystroke
  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late final TextEditingController _refController;

  @override
  void initState() {
    super.initState();
    final provider = context.read<QuoteProvider>();
    _nameController = TextEditingController(text: provider.clientName);
    _addressController = TextEditingController(text: provider.clientAddress);
    _refController = TextEditingController(text: provider.reference);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _refController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<QuoteProvider>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Client Name'),
              onChanged: (value) => provider.updateClientInfo(name: value),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(labelText: 'Client Address'),
              onChanged: (value) => provider.updateClientInfo(address: value),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _refController,
              decoration: const InputDecoration(
                labelText: 'Reference / PO Number',
              ),
              onChanged: (value) => provider.updateClientInfo(ref: value),
            ),
          ],
        ),
      ),
    );
  }
}
