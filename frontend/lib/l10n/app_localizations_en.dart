// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get map => 'Map';

  @override
  String get diagnosis => 'Diagnosis';

  @override
  String get market => 'Market';

  @override
  String get profile => 'Profile';

  @override
  String get agribot => 'AgriBot';

  @override
  String get settings => 'Settings';

  @override
  String get farmMapTitle => 'Farm Map';

  @override
  String get drawField => 'Draw Field';

  @override
  String get manageFields => 'Manage Fields';

  @override
  String get select4Points => 'Select 4 points on map';

  @override
  String pointsSelected(Object count) {
    return '$count/4 points selected';
  }

  @override
  String get drawingMode => 'Drawing Mode';

  @override
  String touchRemainingPoints(Object count) {
    return 'Touch $count remaining points';
  }

  @override
  String healthyFields(Object count) {
    return '$count healthy';
  }

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get fieldInfoTitle => 'Field Information';

  @override
  String get fieldDrawn => 'Field drawn successfully';

  @override
  String estimatedArea(Object area) {
    return 'Estimated area: $area ha';
  }

  @override
  String get fieldNameLabel => 'Field Name *';

  @override
  String get fieldNameHint => 'EX: Rice Field A1';

  @override
  String get navStats => 'Stats';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navPrices => 'Prices';

  @override
  String get priceDetailTitle => 'Price Details';

  @override
  String get dataNotFound => 'Data not found';

  @override
  String get goBack => 'Go back';

  @override
  String get highestPrice => 'Highest Price';

  @override
  String get lowestPrice => 'Lowest Price';

  @override
  String get recentPriceHistory => 'Recent Price History';

  @override
  String get dateLabel => 'Date';

  @override
  String get priceLabel => 'Price';

  @override
  String get noChartData => 'No chart data available';

  @override
  String get personalInfo => 'Personal Info';

  @override
  String get notifications => 'Notifications';

  @override
  String get changePassword => 'Change Password';

  @override
  String get language => 'Language';

  @override
  String get vietnamese => 'Vietnamese';

  @override
  String get english => 'English';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmMsg => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get version => 'Version';

  @override
  String get hello => 'Hello,';

  @override
  String get defaultUser => 'User';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get yourFarm => 'Your Farm';

  @override
  String get weather => 'Weather';

  @override
  String get pestAlerts => 'Pest Alerts';

  @override
  String get cropPlan => 'Crop Plan';

  @override
  String get tasksToday => 'Tasks to do today:';

  @override
  String get cropHealth => 'Crop Health';

  @override
  String get average => 'Average';

  @override
  String get highest => 'Highest';

  @override
  String get lowest => 'Lowest';

  @override
  String get agriPrices => 'Agricultural Prices';

  @override
  String get weatherForecast => 'Weather Forecast';

  @override
  String get weatherDesc =>
      'Detailed and accurate agricultural weather information';

  @override
  String get searchLocationHint => 'Search for a location...';

  @override
  String get feelsLike => 'Feels like';

  @override
  String get humidityLabel => 'Humidity';

  @override
  String get wind => 'Wind';

  @override
  String get chanceOfRain => 'Chance of rain';

  @override
  String get detailedForecast => 'Detailed Forecast';

  @override
  String get hourlyBtn => 'Hourly';

  @override
  String get dailyBtn => 'Daily';

  @override
  String get today => 'Today';

  @override
  String get aiWeatherAnalysis => 'AI Agricultural Analysis';

  @override
  String get riskLabel => 'Risk: ';

  @override
  String get aiAnalyzing => 'AI is analyzing weather...';

  @override
  String get noFieldCreated => 'No fields created yet';

  @override
  String get createFieldHint =>
      'Please create a field in the \"Map\" tab to see pest risk forecasts';

  @override
  String get viewHistory => 'View history:';

  @override
  String years(Object count) {
    return '$count years';
  }

  @override
  String get cannotLoadData => 'Cannot load data';

  @override
  String get unknownError => 'An unknown error occurred';

  @override
  String get retry => 'Retry';

  @override
  String get activityWarning => 'Activity Warnings';

  @override
  String historyTitle(Object years) {
    return 'Appearance History ($years years)';
  }

  @override
  String get highRiskWarning => 'High Risk Warning';

  @override
  String get highRiskMessage =>
      'Historical data shows a high risk of pest outbreaks in this area.';

  @override
  String get mediumRisk => 'Medium Risk';

  @override
  String get mediumRiskMessage => 'Some pests have appeared in recent years.';

  @override
  String get lowRisk => 'Low Risk';

  @override
  String lowRiskMessage(Object years) {
    return 'No significant pest history detected over the past $years years.';
  }

  @override
  String get noWarnings => 'No warnings available';

  @override
  String get noHistoryData => 'No historical data available';

  @override
  String get detectedPests => 'Detected Pest Types';

  @override
  String occurrences(Object count) {
    return '$count times';
  }

  @override
  String get totalOccurrences => 'Total detections:';

  @override
  String get yearlyChart => 'Yearly Chart';

  @override
  String get yourFields => 'Your Fields';

  @override
  String fieldsManaging(Object count) {
    return '$count fields managing';
  }

  @override
  String get marketTitle => 'Agricultural Market';

  @override
  String get errorPrefix => 'Error: ';

  @override
  String get nameLabel => 'Name';

  @override
  String get latestPrice => 'Latest Price';

  @override
  String get change24h => '24h Change';

  @override
  String get catGrains => 'Grains';

  @override
  String get catFruits => 'Fruits';

  @override
  String get catSpices => 'Spices';

  @override
  String get catRubber => 'Rubber';

  @override
  String get catNuts => 'Nuts';

  @override
  String get catCoffee => 'Coffee';

  @override
  String get catVegetables => 'Vegetables';

  @override
  String get catLegumes => 'Legumes';

  @override
  String get catOilseeds => 'Oilseeds';

  @override
  String get catSugar => 'Sugar';

  @override
  String get catTea => 'Tea';

  @override
  String get catTobacco => 'Tobacco';

  @override
  String get catCotton => 'Cotton';

  @override
  String get catAll => 'All';

  @override
  String get aiAssistantTitle => 'Agricultural AI Assistant';

  @override
  String get newChat => 'New Chat';

  @override
  String get clearChatHistory => 'Clear current chat history?';

  @override
  String get askAboutCrops => 'Ask about crops, diseases...';

  @override
  String get askCrops1 => 'How to prevent rice pests?';

  @override
  String get askCrops2 => 'What is the irrigation schedule?';

  @override
  String get askCrops3 => 'How to treat acidic soil?';

  @override
  String get askCrops4 => 'When to apply NPK fertilizer?';

  @override
  String get askCrops5 => 'How to identify rice blast disease?';

  @override
  String get aiWelcome =>
      '👋 Hello! I am **AgriBot** – your agricultural AI assistant.\n\nI can help you with:\n  • 🌱 Corp care advice\n  • 🦠 Pest identification and prevention\n  • 🌤️ Weather-based recommendations\n  • 🧪 Soil improvement and fertilization\n\nAsk me anything!';

  @override
  String get analyzeNow => 'Analyze now';

  @override
  String get analyzingDisease => 'Analyzing disease';

  @override
  String get waitAnalyzing =>
      'Please wait, the system is analyzing for accurate results';

  @override
  String get diseaseDetected => 'Detected Disease';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get severity => 'Severity';

  @override
  String get description => 'Description';

  @override
  String get symptoms => 'Symptoms';

  @override
  String get treatment => 'Treatment';

  @override
  String get prevention => 'Prevention';

  @override
  String get analyzeAnother => 'Analyze another photo';

  @override
  String get insightsTitle => '📊 Insights';

  @override
  String get recommendationsTitle => '💡 Recommendations';

  @override
  String get totalFieldsCount => 'Total fields';

  @override
  String get unitField => 'fields';

  @override
  String get totalArea => 'Total area';

  @override
  String get averageNDVI => 'Average NDVI';

  @override
  String get rainfall => 'Rainfall';

  @override
  String get soilMoisture => 'Soil moisture';

  @override
  String get unknown => 'Unknown';

  @override
  String get alerts => 'Alerts';

  @override
  String get notificationsUnit => 'notifications';

  @override
  String get aiAnalysisTitle => 'AI Analysis';

  @override
  String get aiAnalysisSub => 'AgriBot analyzes farm data';

  @override
  String get analyze => 'Analyze';

  @override
  String get currentWeather => 'Current Weather';

  @override
  String get fieldStatusTitle => 'Field Status';

  @override
  String get seeAll => 'See All';

  @override
  String get soilMoisture7Days => 'Soil Moisture (7 days)';

  @override
  String get recentActivities => 'Recent Activities';

  @override
  String get diseaseDiagnosis => 'Disease Diagnosis';

  @override
  String get riskForecast => 'Risk Forecast';

  @override
  String get monitorCropHealth => 'Monitor Crop Health';

  @override
  String get detectDiseaseAi => 'Detect diseases with Artificial Intelligence';

  @override
  String get uploadImageAnalyze => 'Upload crop image for disease analysis';

  @override
  String get takeClearPhoto =>
      'Take a clear photo of leaves, stems, or fruits for accurate results';

  @override
  String get selectPhoto => 'Select Photo';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get aiAssistant => 'Agricultural AI Assistant';

  @override
  String hoursAgo(Object hours) {
    return '$hours hours ago';
  }

  @override
  String daysAgo(Object days) {
    return '$days days ago';
  }

  @override
  String get pickField => 'Pick a field';

  @override
  String get selectFieldHint => 'Select a field to view details';

  @override
  String get noNdviHistory => 'No NDVI historical data available';

  @override
  String get ndviChart => 'NDVI Chart';

  @override
  String dataPoints(Object count) {
    return '$count data points';
  }

  @override
  String get noSoilData => 'No soil data for this area';

  @override
  String get soilDataTitle => 'Soil Data (Latest)';

  @override
  String get provinceCity => 'Province/City';

  @override
  String get distance => 'Distance';

  @override
  String get soilMoisturePercent => 'Soil Moisture (%)';

  @override
  String get soilType => 'Soil Type';

  @override
  String get recommendedCrops => 'Recommended Crops';

  @override
  String get fieldInfo => 'Field Information';

  @override
  String get fieldName => 'Name';

  @override
  String get cropType => 'Crop Type';

  @override
  String get ndviStatus => 'NDVI Status';

  @override
  String get moistureStatus => 'Moisture Status';

  @override
  String get mapLayers => 'Map Layers';

  @override
  String get layerSatellite => 'Satellite';

  @override
  String get layerStreet => 'Street';

  @override
  String get layerTerrain => 'Terrain';

  @override
  String get save => 'Save';

  @override
  String get cropRice => 'Rice';

  @override
  String get cropFruit => 'Fruit Trees';

  @override
  String get cropIndustrial => 'Industrial Crops';

  @override
  String get cropVegetable => 'Vegetables';

  @override
  String get cropOther => 'Other';

  @override
  String get enterFieldName => 'Please enter field name!';

  @override
  String get fieldAdded => '✅ New field added!';

  @override
  String get editField => 'Edit Field';

  @override
  String get fieldUpdated => '✅ Field updated!';

  @override
  String get updateFailed => '❌ Cannot update field';

  @override
  String get confirmDelete => 'Confirm Delete';

  @override
  String deleteConfirmMsg(Object name) {
    return 'Are you sure you want to delete field \"$name\"?';
  }

  @override
  String get deleteWarning =>
      'This action cannot be undone. All related data will be deleted.';

  @override
  String get fieldDeleted => '✅ Field deleted!';

  @override
  String get deleteFailed => '❌ Cannot delete field';

  @override
  String get adminPanelTitle => 'System Administration';

  @override
  String get totalUsers => 'Total Users';

  @override
  String get activeUsers => 'Active';

  @override
  String get inactiveUsers => 'Inactive';

  @override
  String get superusers => 'Admins';

  @override
  String get overview => 'Overview';

  @override
  String get users => 'Users';

  @override
  String get fields => 'Fields';

  @override
  String get searchUserHint => 'Search by email, username...';

  @override
  String get status => 'Status';

  @override
  String get createdAt => 'Created At';

  @override
  String get actions => 'Actions';

  @override
  String get activeStatus => 'Active';

  @override
  String get inactiveStatus => 'Inactive';

  @override
  String get deactivate => 'Deactivate';

  @override
  String get activate => 'Activate';

  @override
  String deleteUserConfirmMsg(Object username) {
    return 'Are you sure you want to delete user \"$username\"?\n\nThis action cannot be undone.';
  }

  @override
  String get deleteSuccess => 'User deleted successfully';

  @override
  String get updateStatusSuccess => 'Status updated successfully';

  @override
  String get noFieldsFound => 'No fields yet';

  @override
  String get ownerLabel => 'Owner: ';

  @override
  String get areaLabel => 'Area: ';

  @override
  String get viewOnMap => 'View on map';

  @override
  String get cropDistribution => 'Crop Type Distribution';

  @override
  String get loadMore => 'Load more';

  @override
  String get confirm => 'Confirm';

  @override
  String get usernameLabel => 'Username';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get locationNotFound => 'Farm location not found';

  @override
  String get page => 'Page';

  @override
  String get refresh => 'Refresh';

  @override
  String get search => 'Search';

  @override
  String get userNotFound => 'User not found';

  @override
  String get adminRole => 'Admin';

  @override
  String get updateStatusFailed => 'Failed to update status';
}
