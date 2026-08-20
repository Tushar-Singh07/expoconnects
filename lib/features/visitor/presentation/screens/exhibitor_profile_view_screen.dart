import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expoconnects/features/exhibitor/data/sources/exhibitor_remote_data_source.dart';
import 'package:expoconnects/features/exhibitor/data/models/company_model.dart';

class ExhibitorProfileViewScreen extends ConsumerWidget {
  final String companyId;
  const ExhibitorProfileViewScreen({super.key, required this.companyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Exhibitor Profile'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: FutureBuilder<CompanyModel>(
        future: ref.read(exhibitorRemoteDataSourceProvider).getCompanyById(companyId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: colorScheme.primary));
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: TextStyle(color: colorScheme.error)));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('Exhibitor not found'));
          }
          final company = snapshot.data!;

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: colorScheme.primary.withOpacity(0.2), width: 2),
                        ),
                        child: CircleAvatar(
                          radius: 56,
                          backgroundColor: colorScheme.primaryContainer,
                          backgroundImage: company.logoUrl != null && company.logoUrl!.isNotEmpty
                              ? NetworkImage(company.logoUrl!)
                              : null,
                          child: company.logoUrl == null || company.logoUrl!.isEmpty
                              ? Icon(Icons.business, size: 50, color: colorScheme.onPrimaryContainer)
                              : null,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        company.name, 
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: colorScheme.onSurface, letterSpacing: -0.5),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'STALL: ${company.stallNumber}', 
                          style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        company.description ?? 'A premier exhibitor showcasing innovative solutions at the expo.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 16, height: 1.6),
                      ),
                      const SizedBox(height: 40),
                      Row(
                        children: [
                          Icon(Icons.inventory_2_rounded, color: colorScheme.primary, size: 24),
                          const SizedBox(width: 12),
                          Text(
                            'Product Catalog', 
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: colorScheme.onSurface, letterSpacing: -0.5)
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              if (company.products.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      children: [
                        Icon(Icons.shopping_bag_outlined, size: 64, color: colorScheme.outlineVariant),
                        const SizedBox(height: 16),
                        Text('No products listed yet.', style: TextStyle(color: colorScheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = company.products[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: colorScheme.outlineVariant),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(24),
                              onTap: () => _showProductDetails(context, product, colorScheme),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 70,
                                      height: 70,
                                      decoration: BoxDecoration(
                                        color: colorScheme.primary.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: product.imageUrl != null && product.imageUrl!.isNotEmpty
                                            ? Image.network(product.imageUrl!, fit: BoxFit.cover)
                                            : Icon(Icons.image_outlined, color: colorScheme.primary.withOpacity(0.5)),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name, 
                                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: colorScheme.onSurface),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            product.price ?? 'Contact for Price', 
                                            style: TextStyle(color: colorScheme.primary, fontSize: 14, fontWeight: FontWeight.w700),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: colorScheme.primary.withOpacity(0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(Icons.chevron_right_rounded, color: colorScheme.primary, size: 20),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: company.products.length,
                    ),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
    );
  }

  void _showProductDetails(BuildContext context, dynamic product, ColorScheme colorScheme) {
    // Check if product is a map or a model
    final String name = product is Map ? product['name'] : product.name;
    final String? description = product is Map ? product['description'] : product.description;
    final String? price = product is Map ? product['price'] : product.price;
    final String? imageUrl = product is Map ? product['imageUrl'] : product.imageUrl;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(color: colorScheme.outlineVariant, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Text(name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: colorScheme.onSurface, letterSpacing: -0.5)),
            const SizedBox(height: 20),
            if (imageUrl != null && imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(imageUrl, height: 250, width: double.infinity, fit: BoxFit.cover),
              ),
            const SizedBox(height: 24),
            Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              description ?? 'No detailed description available for this product.', 
              style: TextStyle(fontSize: 15, color: colorScheme.onSurfaceVariant, height: 1.6)
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Price', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
                  Text(
                    price ?? "Contact for info",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: colorScheme.primary)
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('CLOSE'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
