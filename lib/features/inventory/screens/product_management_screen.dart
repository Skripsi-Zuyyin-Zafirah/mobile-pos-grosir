import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/status_chip.dart';

class ProductManagementScreen extends StatelessWidget {
  const ProductManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leadingWidth: 0,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, color: AppColors.outline, size: 20,),
            ),
            const SizedBox(width: 12),
            Text(
              'WholesalePro',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.outline),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.outline),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search and Filter Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari inventaris berdasarkan nama, ID, atau kategori...',
                prefixIcon: const Icon(Icons.search, color: AppColors.outline),
                filled: true,
                fillColor: AppColors.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.filter_list, color: AppColors.onSurface),
                    label: const Text('Saring', style: TextStyle(color: AppColors.onSurface)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surfaceContainerLowest,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: AppColors.outlineVariant.withOpacity(0.2)),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download, color: AppColors.onSurface),
                    label: const Text('Ekspor', style: TextStyle(color: AppColors.onSurface)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surfaceContainerLowest,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: AppColors.outlineVariant.withOpacity(0.2)),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Inventory List (Mobile simplified view)
            Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
              ),
              child: Column(
                children: [
                  _buildInventoryItem(
                    id: '#WP-9021',
                    name: 'Industrial Air Compressor V2',
                    category: 'Mesin Berat',
                    price: '\$1,240.00',
                    status: StockStatus.high,
                    statusText: 'Tersedia (42)',
                  ),
                  const Divider(height: 1, color: AppColors.surfaceContainer),
                  _buildInventoryItem(
                    id: '#WP-8812',
                    name: 'Titanium Drill Bit Set (12pc)',
                    category: 'Alat & Perangkat Keras',
                    price: '\$89.99',
                    status: StockStatus.low,
                    statusText: 'Stok Menipis (3)',
                  ),
                  const Divider(height: 1, color: AppColors.surfaceContainer),
                  _buildInventoryItem(
                    id: '#WP-7654',
                    name: 'Pro-Shield Safety Goggles',
                    category: 'Perlengkapan Keselamatan',
                    price: '\$24.50',
                    status: StockStatus.priority,
                    statusText: 'Dalam Antrean (120)',
                  ),
                   const Divider(height: 1, color: AppColors.surfaceContainer),
                  _buildInventoryItem(
                    id: '#WP-5432',
                    name: 'Auto-Darkening Welding Helmet',
                    category: 'Perlengkapan Keselamatan',
                    price: '\$285.00',
                    status: StockStatus.high,
                    statusText: 'Tersedia (18)',
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            // Pagination dummy
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Menampilkan 1 hingga 4 dari 1.240', style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 12)),
                  Row(
                    children: [
                      Text('Seb', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                      SizedBox(width: 16),
                      Text('Lanjut', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 100), // padding
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.onPrimary),
      ),
    );
  }

  Widget _buildInventoryItem({
    required String id,
    required String name,
    required String category,
    required String price,
    required StockStatus status,
    required String statusText,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.image, color: AppColors.outline),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurface),
                ),
                Text(
                  '$id • $category',
                  style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurface),
                    ),
                    StatusChip(status: status, label: statusText),
                  ],
                ),
              ],
            ),
          ),
           Column(
            children: [
              IconButton(onPressed: (){}, icon: const Icon(Icons.edit, size: 18, color: AppColors.outline,)),
              IconButton(onPressed: (){}, icon: const Icon(Icons.delete, size: 18, color: AppColors.error,)),
            ],
          )
        ],
      ),
    );
  }
}
