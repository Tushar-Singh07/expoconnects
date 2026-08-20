import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:expoconnects/widgets/custom_text_field.dart';
import 'package:expoconnects/core/services/upload_service.dart';
import 'package:expoconnects/core/utils/image_picker_utils.dart';
import 'package:expoconnects/features/exhibitor/data/models/product_model.dart';
import '../providers/leads_provider.dart';

class ProductCatalogScreen extends ConsumerWidget {
  const ProductCatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(catalogNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Product Catalog')),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(catalogNotifierProvider),
        child: catalogAsync.when(
          data: (products) => products.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: products.length,
                  itemBuilder: (context, index) => _buildProductCard(context, ref, products[index]),
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(child: Text('Error: $e')),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddProductSheet(context),
        label: const Text('Add Product'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _showAddProductSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddProductSheet(),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text('No products yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, WidgetRef ref, ProductModel product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: product.imageUrl != null && product.imageUrl!.isNotEmpty
              ? Image.network(product.imageUrl!, width: 50, height: 50, fit: BoxFit.cover)
              : Container(width: 50, height: 50, color: Colors.grey[200], child: const Icon(Icons.inventory_2, color: Colors.grey)),
        ),
        title: Text(product.name),
        subtitle: Text(product.price ?? 'Contact for price'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => ref.read(catalogNotifierProvider.notifier).removeProduct(product.id),
        ),
      ),
    );
  }
}

class AddProductSheet extends ConsumerStatefulWidget {
  const AddProductSheet({super.key});
  @override
  ConsumerState<AddProductSheet> createState() => _AddProductSheetState();
}

class _AddProductSheetState extends ConsumerState<AddProductSheet> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  XFile? _image;
  bool _isSaving = false;

  Future<void> _pick() async {
    final img = await ImagePickerUtils.pickImage();
    if (img != null) setState(() => _image = img);
  }

  Future<void> _save() async {
    if (_nameController.text.isEmpty) return;
    setState(() => _isSaving = true);
    try {
      String? url;
      if (_image != null) url = await ref.read(uploadServiceProvider).uploadImage(_image!);
      await ref.read(catalogNotifierProvider.notifier).addProduct(
        _nameController.text.trim(),
        _descController.text.trim(),
        _priceController.text.trim(),
        url,
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 40),
      decoration: BoxDecoration(
        color: colorScheme.surface, 
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32))
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: colorScheme.outlineVariant, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 24),
          Text('New Product', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: colorScheme.onSurface, letterSpacing: -0.5)),
          const SizedBox(height: 24),
          InkWell(
            onTap: _pick, 
            borderRadius: BorderRadius.circular(50),
            child: CircleAvatar(
              radius: 50,
              backgroundColor: colorScheme.primary.withOpacity(0.1),
              backgroundImage: _image != null 
                ? (kIsWeb ? NetworkImage(_image!.path) : FileImage(File(_image!.path)) as ImageProvider)
                : null, 
              child: _image == null ? Icon(Icons.add_a_photo_rounded, color: colorScheme.primary, size: 30) : null
            )
          ),
          const SizedBox(height: 32),
          CustomTextField(controller: _nameController, label: 'Product Name', prefixIcon: Icons.shopping_bag_outlined),
          const SizedBox(height: 16),
          CustomTextField(controller: _descController, label: 'Description', prefixIcon: Icons.description_outlined, maxLines: 2),
          const SizedBox(height: 16),
          CustomTextField(controller: _priceController, label: 'Price (e.g. \$99)', prefixIcon: Icons.payments_outlined),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _save, 
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: _isSaving 
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) 
                : const Text('ADD TO CATALOG', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
            ),
          ),
        ],
      ),
    );
  }
}
