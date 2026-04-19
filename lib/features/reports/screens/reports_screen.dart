import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.surface,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          leadingWidth: 0,
          title: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: AppColors.outline),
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
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.outline,
            indicatorColor: AppColors.primary,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
            tabs: [
              Tab(text: 'HARIAN'),
              Tab(text: 'MINGGUAN'),
              Tab(text: 'BULANAN'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ReportTabContent(period: 'Hari Ini, 24 Okt', revenue: 'Rp 14.500.000', orders: 42, avgOrderValue: 'Rp 345.238'),
            _ReportTabContent(period: 'Minggu Ini, Okt 18-24', revenue: 'Rp 98.240.000', orders: 285, avgOrderValue: 'Rp 344.701'),
            _ReportTabContent(period: 'Bulan Oktober', revenue: 'Rp 412.500.000', orders: 1142, avgOrderValue: 'Rp 361.208'),
          ],
        ),
      ),
    );
  }
}

class _ReportTabContent extends StatelessWidget {
  final String period;
  final String revenue;
  final int orders;
  final String avgOrderValue;

  const _ReportTabContent({
    required this.period,
    required this.revenue,
    required this.orders,
    required this.avgOrderValue,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            period,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.outline,
            ),
          ),
          const SizedBox(height: 16),
          // Ringkasan Keuangan
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                )
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.account_balance_wallet, color: AppColors.onPrimaryContainer, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'TOTAL PENDAPATAN',
                      style: TextStyle(color: AppColors.onPrimaryContainer, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.0),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  revenue,
                  style: const TextStyle(color: AppColors.onPrimary, fontSize: 36, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMetricStat('PESANAN', orders.toString()),
                    _buildMetricStat('RATA-RATA PESANAN', avgOrderValue),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 32),
          
          // Penjualan Teratas
          const Text(
            'Barang Terlaris',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          _buildTopItem('1', 'Marlboro Red 20s - Carton', 'Rp 3.250.000', '10 Terjual'),
          const SizedBox(height: 12),
          _buildTopItem('2', 'Premium Palm Cooking Oil 2L', 'Rp 1.146.000', '30 Terjual'),
          const SizedBox(height: 12),
          _buildTopItem('3', 'Mineral Water 600ml Case (24)', 'Rp 960.000', '20 Terjual'),
          
          const SizedBox(height: 100), // padding untuk navigasi bawah
        ],
      ),
    );
  }

  Widget _buildMetricStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.onPrimaryContainer, fontSize: 10, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(color: AppColors.onPrimary, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTopItem(String rank, String name, String revenue, String sales) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '#$rank',
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  sales,
                  style: const TextStyle(color: AppColors.outline, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            revenue,
            style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
