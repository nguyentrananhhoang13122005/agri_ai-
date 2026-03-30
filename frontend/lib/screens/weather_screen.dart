// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../models/api_models.dart';
import '../viewmodels/weather_viewmodel.dart';
import '../utils/mock_translation.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final locale = Localizations.localeOf(context).languageCode;
      context.read<WeatherViewModel>().initWeather(locale);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F6),
      body: Consumer<WeatherViewModel>(
        builder: (context, viewModel, child) {
          final l10n = AppLocalizations.of(context)!;
          final localeCode = Localizations.localeOf(context).languageCode;
          
          // Refresh AI analysis if language changed
          Future.microtask(() => viewModel.updateLanguage(localeCode));
          
          if (viewModel.errorMessage != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(viewModel.errorMessage!)),
              );
              viewModel.clearErrorMessage();
            });
          }

          // Move map when location changes
          // Note: This might be called frequently, so we should check if it's needed
          // Ideally, we should use a listener, but for now this works if we check distance
          // or just let it move. To avoid loop, we can check if map center is different.
          // However, mapController.move is safe to call.
          // Better approach: Use a listener in initState on the viewModel.

          return viewModel.isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFF0BDA50)))
              : SafeArea(
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(viewModel, l10n, localeCode),
                              const SizedBox(height: 24),
                              if (viewModel.weatherData != null) ...[
                                _buildCurrentWeatherCard(viewModel, localeCode),
                                const SizedBox(height: 24),
                                _buildDetailsGrid(viewModel, l10n),
                                const SizedBox(height: 24),
                                _buildForecastSection(viewModel, l10n, localeCode),
                                const SizedBox(height: 24),
                                _buildAiAnalysisSection(viewModel, l10n),
                                const SizedBox(height: 24),
                                _buildMapSection(viewModel),
                                const SizedBox(height: 24),
                              ],
                            ],
                          ),
                        ),
                      ),
                      if (viewModel.showSearchResults)
                        Positioned(
                          top: 80,
                          left: 24,
                          right: 24,
                          child: Card(
                            elevation: 4,
                            child: Container(
                              constraints: const BoxConstraints(maxHeight: 200),
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: viewModel.searchResults.length,
                                itemBuilder: (context, index) {
                                  final result = viewModel.searchResults[index];
                                  return ListTile(
                                    title: Text(result['name']),
                                    subtitle: Text(
                                        '${result['city']}, ${result['country']}'),
                                    onTap: () {
                                      viewModel.selectLocation(result);
                                      _searchController.text = result['name'];
                                      _mapController.move(
                                          LatLng(result['lat'], result['lon']),
                                          13);
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
        },
      ),
    );
  }

  Widget _buildHeader(WeatherViewModel viewModel, AppLocalizations l10n, String localeCode) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: const Icon(Icons.arrow_back_ios_new,
                    size: 20, color: Color(0xFF111813)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                l10n.weatherForecast,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF111813),
                  letterSpacing: -0.5,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          l10n.weatherDesc,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF61896F),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: (query) => viewModel.searchLocation(query),
                  decoration: InputDecoration(
                    hintText: l10n.searchLocationHint,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    suffixIcon: const Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            if (viewModel.farms.isNotEmpty)
              Container(
                height: 48,
                constraints: const BoxConstraints(maxWidth: 160),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<FarmAreaResponseDTO>(
                    value: viewModel.selectedFarm,
                    isExpanded: true,
                    icon: const Icon(Icons.expand_more, color: Colors.grey),
                    selectedItemBuilder: (context) => viewModel.farms
                        .map(
                          (farm) => Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              farm.name.tr(localeCode),
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        )
                        .toList(),
                    items: viewModel.farms
                        .map(
                          (farm) => DropdownMenuItem(
                            value: farm,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  farm.name.tr(localeCode),
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                                if (farm.cropType != null)
                                  Text(
                                    farm.cropType!.tr(localeCode),
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey.shade600),
                                  ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (farm) {
                      if (farm != null) viewModel.selectFarm(farm);
                    },
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildCurrentWeatherCard(WeatherViewModel viewModel, String localeCode) {
    final current = viewModel.weatherData!['current'];
    final weatherCode = current['weather_code'];
    final weatherInfo = viewModel.getWeatherInfo(weatherCode, localeCode);
    final now = DateTime.now();
    final dateStr = DateFormat('EEEE, dd/MM/yyyy - HH:mm', localeCode).format(now);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    viewModel.locationName.tr(localeCode),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111813),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dateStr,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _getWeatherIcon(weatherInfo['icon'], 64),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${current['temperature_2m']}°C',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111813),
                    ),
                  ),
                  Text(
                    weatherInfo['desc'],
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFF61896F),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsGrid(WeatherViewModel viewModel, AppLocalizations l10n) {
    final current = viewModel.weatherData!['current'];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 2.5,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildDetailItem(Icons.thermostat, l10n.feelsLike,
            '${current['apparent_temperature']}°C', Colors.green),
        _buildDetailItem(Icons.water_drop, l10n.humidityLabel,
            '${current['relative_humidity_2m']}%', Colors.blue),
        _buildDetailItem(
            Icons.air, l10n.wind, '${current['wind_speed_10m']} km/h', Colors.grey),
        _buildDetailItem(Icons.umbrella, l10n.chanceOfRain,
            '${current['precipitation'] ?? 0}%', Colors.purple),
      ],
    );
  }

  Widget _buildDetailItem(
      IconData icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111813),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildForecastSection(WeatherViewModel viewModel, AppLocalizations l10n, String localeCode) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.detailedForecast,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111813),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    _buildTabButton(viewModel, 'hourly', l10n.hourlyBtn),
                    _buildTabButton(viewModel, 'daily', l10n.dailyBtn),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 140,
            child: viewModel.forecastTab == 'hourly'
                ? _buildHourlyForecast(viewModel, localeCode)
                : _buildDailyForecast(viewModel, l10n, localeCode),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(WeatherViewModel viewModel, String id, String label) {
    final isSelected = viewModel.forecastTab == id;
    return GestureDetector(
      onTap: () => viewModel.setForecastTab(id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 2,
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color:
                isSelected ? const Color(0xFF111813) : const Color(0xFF61896F),
          ),
        ),
      ),
    );
  }

  Widget _buildHourlyForecast(WeatherViewModel viewModel, String localeCode) {
    final hourly = viewModel.weatherData!['hourly'];
    final times = hourly['time'] as List;
    final temps = hourly['temperature_2m'] as List;
    final codes = hourly['weather_code'] as List;
    final probs = hourly['precipitation_probability'] as List;

    // Get next 24 hours starting from current hour
    final now = DateTime.now();
    final currentHour = now.hour;

    // Find index of current hour (simplified)
    int startIndex = 0;
    for (int i = 0; i < times.length; i++) {
      if (DateTime.parse(times[i]).hour == currentHour) {
        startIndex = i;
        break;
      }
    }

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: 24, // Show next 24 hours
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (context, index) {
        final i = startIndex + index;
        if (i >= times.length) return const SizedBox();

        final time = DateTime.parse(times[i]);
        final temp = temps[i];
        final code = codes[i];
        final prob = probs[i];
        final weatherInfo = viewModel.getWeatherInfo(code, localeCode);

        return Container(
          width: 80,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                '${time.hour}:00',
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              _getWeatherIcon(weatherInfo['icon'], 32),
              Text(
                '$temp°',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.water_drop, size: 12, color: Colors.blue),
                  Text(
                    '$prob%',
                    style: const TextStyle(fontSize: 10, color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDailyForecast(WeatherViewModel viewModel, AppLocalizations l10n, String localeCode) {
    final daily = viewModel.weatherData!['daily'];
    final times = daily['time'] as List;
    final maxTemps = daily['temperature_2m_max'] as List;
    final minTemps = daily['temperature_2m_min'] as List;
    final codes = daily['weather_code'] as List;
    final probs = daily['precipitation_probability_max'] as List;

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: times.length,
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (context, index) {
        final time = DateTime.parse(times[index]);
        final maxTemp = maxTemps[index];
        final minTemp = minTemps[index];
        final code = codes[index];
        final prob = probs[index];
        final weatherInfo = viewModel.getWeatherInfo(code, localeCode);

        final dayName =
            index == 0 ? l10n.today : DateFormat('E', localeCode).format(time);

        return Container(
          width: 100,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                dayName,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              _getWeatherIcon(weatherInfo['icon'], 32),
              Text(
                '$maxTemp° / $minTemp°',
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.water_drop, size: 12, color: Colors.blue),
                  Text(
                    '$prob%',
                    style: const TextStyle(fontSize: 10, color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMapSection(WeatherViewModel viewModel) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: viewModel.currentLocation,
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.openagri.app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: viewModel.currentLocation,
                width: 40,
                height: 40,
                child: const Icon(
                  Icons.location_on,
                  color: Color(0xFF0BDA50),
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAiAnalysisSection(WeatherViewModel viewModel, AppLocalizations l10n) {
    final riskColors = {
      'low': const Color(0xFF0BDA50),
      'medium': Colors.orange,
      'high': Colors.red,
    };
    final riskLabels = {
      'low': l10n.lowRisk,
      'medium': l10n.mediumRisk,
      'high': l10n.highRiskWarning,
    };

    if (viewModel.isLoadingAnalysis) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF0BDA50),
              ),
            ),
            const SizedBox(width: 12),
            Text(l10n.aiAnalyzing,
                style: const TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    final analysis = viewModel.aiAnalysis;
    if (analysis == null) return const SizedBox();

    final riskLevel = analysis['risk_level'] as String? ?? 'unknown';
    final riskColor = riskColors[riskLevel] ?? Colors.grey;
    final riskLabel = riskLabels[riskLevel] ?? l10n.unknown;
    final summary = analysis['summary'] as String? ?? '';
    final insights = (analysis['insights'] as List?)?.cast<String>() ?? [];
    final recommendations =
        (analysis['recommendations'] as List?)?.cast<String>() ?? [];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF13EC5B), Color(0xFF0BDA50)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.smart_toy,
                      color: Color(0xFF0BDA50), size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.aiWeatherAnalysis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.circle, color: riskColor, size: 10),
                      const SizedBox(width: 4),
                      Text(
                        '$riskLabel',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: riskColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Summary
                if (summary.isNotEmpty) ...[
                  Text(
                    summary,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF333333),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                // Insights
                if (insights.isNotEmpty) ...[
                  Text(
                    l10n.insightsTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111813),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...insights.map(
                    (insight) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline,
                              size: 16, color: Color(0xFF61896F)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(insight,
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF444444),
                                    height: 1.4)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                // Recommendations
                if (recommendations.isNotEmpty) ...[
                  Text(
                    l10n.recommendationsTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111813),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...recommendations.asMap().entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            decoration: const BoxDecoration(
                              color: Color(0xFF0BDA50),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${e.key + 1}',
                                style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(e.value,
                                style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF444444),
                                    height: 1.4)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getWeatherIcon(String iconName, double size) {
    IconData iconData;
    Color color = Colors.orange;

    switch (iconName) {
      case 'clear_day':
        iconData = Icons.wb_sunny;
        color = Colors.orange;
        break;
      case 'partly_cloudy_day':
        iconData = Icons.wb_cloudy;
        color = Colors.orangeAccent;
        break;
      case 'cloudy':
        iconData = Icons.cloud;
        color = Colors.grey;
        break;
      case 'rainy':
      case 'rainy_heavy':
        iconData = Icons.grain;
        color = Colors.blue;
        break;
      case 'rainy_light':
        iconData = Icons.water_drop_outlined;
        color = Colors.lightBlue;
        break;
      case 'thunderstorm':
        iconData = Icons.flash_on;
        color = Colors.deepPurple;
        break;
      case 'foggy':
        iconData = Icons.blur_on;
        color = Colors.blueGrey;
        break;
      default:
        iconData = Icons.wb_sunny;
    }

    return Icon(iconData, size: size, color: color);
  }
}
