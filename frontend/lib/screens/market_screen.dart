// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/api_models.dart';
import '../utils/mock_translation.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/commodity_price_viewmodel.dart';
import '../views/commodity_price_detail_view.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel =
          Provider.of<CommodityPriceViewModel>(context, listen: false);
      viewModel.loadCommodities();
      viewModel.loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.marketTitle,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: Consumer<CommodityPriceViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading && viewModel.commodities.isEmpty) {
            return const Center(
                child: CircularProgressIndicator(color: Color(0xFF00C853)));
          }

          if (viewModel.error != null && viewModel.commodities.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    '${l10n.errorPrefix}${viewModel.error}',
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => viewModel.loadCommodities(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00C853),
                      foregroundColor: Colors.white,
                    ),
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Category Filter Tabs
              if (viewModel.categories.isNotEmpty)
                Container(
                  color: Colors.grey[50],
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildCategoryTab(
                          l10n.catAll,
                          viewModel.selectedCategory == null,
                          () {
                            viewModel.setSelectedCategory(null);
                            viewModel.loadCommodities();
                          },
                        ),
                        const SizedBox(width: 8),
                        ...viewModel.categories.map((category) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: _buildCategoryTab(
                              _formatCategory(category),
                              viewModel.selectedCategory == category,
                              () {
                                viewModel.setSelectedCategory(category);
                                viewModel.loadCommodities(category: category);
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),

              // Table Header
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.localeName == 'en' ? 'Name' : 'Tên',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 110,
                      child: Text(
                        l10n.latestPrice,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 80,
                      child: Text(
                        l10n.change24h,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Commodity List
              Expanded(
                child: ListView.separated(
                  itemCount: viewModel.commodities.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    thickness: 1,
                    color: Colors.grey[200],
                  ),
                  itemBuilder: (context, index) {
                    final commodity = viewModel.commodities[index];
                    return _CommodityRow(commodity: commodity);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCategoryTab(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF00C853) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFF00C853) : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? Colors.white : Colors.grey[700],
          ),
        ),
      ),
    );
  }

  String _formatCategory(String category) {
    final lowerCategory = category.toLowerCase().replaceAll('_', ' ');
    switch (lowerCategory) {
      case 'grains': return l10n.catGrains;
      case 'fruits': return l10n.catFruits;
      case 'spices': return l10n.catSpices;
      case 'rubber': return l10n.catRubber;
      case 'nuts': return l10n.catNuts;
      case 'coffee': return l10n.catCoffee;
      case 'vegetables': return l10n.catVegetables;
      case 'legumes': return l10n.catLegumes;
      case 'oilseeds': return l10n.catOilseeds;
      case 'sugar': return l10n.catSugar;
      case 'tea': return l10n.catTea;
      case 'tobacco': return l10n.catTobacco;
      case 'cotton': return l10n.catCotton;
      case 'all': return l10n.catAll;
      default:
        return category.replaceAll('_', ' ').split(' ').map((w) {
          return w[0].toUpperCase() + w.substring(1);
        }).join(' ');
    }
  }
}

class _CommodityRow extends StatelessWidget {
  final CommodityPriceDTO commodity;

  const _CommodityRow({required this.commodity});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final priceFormat =
        NumberFormat.currency(locale: 'vi_VN', symbol: '₫', decimalDigits: 0);
    final isPositive = (commodity.priceChangePercent24h ?? 0) >= 0;
    final changeColor =
        isPositive ? const Color(0xFF00C853) : const Color(0xFFE53935);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (_) =>
                  CommodityPriceViewModel()..loadCommodityDetail(commodity.id),
              child: const CommodityPriceDetailView(),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Name - flexible
            Expanded(
              child: Text(
                commodity.name.tr(l10n.localeName),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Current Price - fixed width for alignment
            SizedBox(
              width: 110,
              child: Text(
                priceFormat.format(commodity.currentPrice ?? 0),
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Price Change - fixed width for alignment
            SizedBox(
              width: 80,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: changeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${isPositive ? '+' : ''}${(commodity.priceChangePercent24h ?? 0).toStringAsFixed(2)}%',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: changeColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
