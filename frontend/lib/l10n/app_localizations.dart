import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi')
  ];

  /// No description provided for @home.
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get home;

  /// No description provided for @map.
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ'**
  String get map;

  /// No description provided for @diagnosis.
  ///
  /// In vi, this message translates to:
  /// **'Chẩn đoán'**
  String get diagnosis;

  /// No description provided for @market.
  ///
  /// In vi, this message translates to:
  /// **'Thị trường'**
  String get market;

  /// No description provided for @profile.
  ///
  /// In vi, this message translates to:
  /// **'Cá nhân'**
  String get profile;

  /// No description provided for @agribot.
  ///
  /// In vi, this message translates to:
  /// **'AgriBot'**
  String get agribot;

  /// No description provided for @settings.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt'**
  String get settings;

  /// No description provided for @farmMapTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ nông trại'**
  String get farmMapTitle;

  /// No description provided for @drawField.
  ///
  /// In vi, this message translates to:
  /// **'Vẽ Vùng Trồng'**
  String get drawField;

  /// No description provided for @manageFields.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý Vùng trồng'**
  String get manageFields;

  /// No description provided for @select4Points.
  ///
  /// In vi, this message translates to:
  /// **'Chọn 4 điểm trên bản đồ'**
  String get select4Points;

  /// No description provided for @pointsSelected.
  ///
  /// In vi, this message translates to:
  /// **'{count}/4 điểm đã chọn'**
  String pointsSelected(Object count);

  /// No description provided for @drawingMode.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ vẽ vùng trồng'**
  String get drawingMode;

  /// No description provided for @touchRemainingPoints.
  ///
  /// In vi, this message translates to:
  /// **'Chạm {count} điểm còn lại'**
  String touchRemainingPoints(Object count);

  /// No description provided for @healthyFields.
  ///
  /// In vi, this message translates to:
  /// **'{count} khỏe mạnh'**
  String healthyFields(Object count);

  /// No description provided for @edit.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa'**
  String get delete;

  /// No description provided for @fieldInfoTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin Vùng trồng'**
  String get fieldInfoTitle;

  /// No description provided for @fieldDrawn.
  ///
  /// In vi, this message translates to:
  /// **'Vùng trồng đã được vẽ'**
  String get fieldDrawn;

  /// No description provided for @estimatedArea.
  ///
  /// In vi, this message translates to:
  /// **'Diện tích ước tính: {area} ha'**
  String estimatedArea(Object area);

  /// No description provided for @fieldNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên vùng trồng *'**
  String get fieldNameLabel;

  /// No description provided for @fieldNameHint.
  ///
  /// In vi, this message translates to:
  /// **'VD: Vùng lúa A1'**
  String get fieldNameHint;

  /// No description provided for @navStats.
  ///
  /// In vi, this message translates to:
  /// **'Thống kê'**
  String get navStats;

  /// No description provided for @navCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Lịch'**
  String get navCalendar;

  /// No description provided for @navPrices.
  ///
  /// In vi, this message translates to:
  /// **'Giá'**
  String get navPrices;

  /// No description provided for @priceDetailTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi Tiết Giá'**
  String get priceDetailTitle;

  /// No description provided for @dataNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy dữ liệu'**
  String get dataNotFound;

  /// No description provided for @goBack.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get goBack;

  /// No description provided for @highestPrice.
  ///
  /// In vi, this message translates to:
  /// **'Giá cao nhất'**
  String get highestPrice;

  /// No description provided for @lowestPrice.
  ///
  /// In vi, this message translates to:
  /// **'Giá thấp nhất'**
  String get lowestPrice;

  /// No description provided for @recentPriceHistory.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử giá gần đây'**
  String get recentPriceHistory;

  /// No description provided for @dateLabel.
  ///
  /// In vi, this message translates to:
  /// **'Ngày'**
  String get dateLabel;

  /// No description provided for @priceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá'**
  String get priceLabel;

  /// No description provided for @noChartData.
  ///
  /// In vi, this message translates to:
  /// **'Không có dữ liệu biểu đồ'**
  String get noChartData;

  /// No description provided for @personalInfo.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin cá nhân'**
  String get personalInfo;

  /// No description provided for @notifications.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo'**
  String get notifications;

  /// No description provided for @changePassword.
  ///
  /// In vi, this message translates to:
  /// **'Đổi mật khẩu'**
  String get changePassword;

  /// No description provided for @language.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get language;

  /// No description provided for @vietnamese.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt'**
  String get vietnamese;

  /// No description provided for @english.
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Anh'**
  String get english;

  /// No description provided for @logout.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get logout;

  /// No description provided for @logoutConfirmMsg.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc chắn muốn đăng xuất?'**
  String get logoutConfirmMsg;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get cancel;

  /// No description provided for @version.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản'**
  String get version;

  /// No description provided for @hello.
  ///
  /// In vi, this message translates to:
  /// **'Xin chào,'**
  String get hello;

  /// No description provided for @defaultUser.
  ///
  /// In vi, this message translates to:
  /// **'Người dùng'**
  String get defaultUser;

  /// No description provided for @dashboard.
  ///
  /// In vi, this message translates to:
  /// **'Bảng điều khiển'**
  String get dashboard;

  /// No description provided for @yourFarm.
  ///
  /// In vi, this message translates to:
  /// **'Trang trại của bạn'**
  String get yourFarm;

  /// No description provided for @weather.
  ///
  /// In vi, this message translates to:
  /// **'Thời tiết'**
  String get weather;

  /// No description provided for @pestAlerts.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo sâu bệnh'**
  String get pestAlerts;

  /// No description provided for @cropPlan.
  ///
  /// In vi, this message translates to:
  /// **'Kế hoạch mùa vụ'**
  String get cropPlan;

  /// No description provided for @tasksToday.
  ///
  /// In vi, this message translates to:
  /// **'Công việc cần làm hôm nay:'**
  String get tasksToday;

  /// No description provided for @cropHealth.
  ///
  /// In vi, this message translates to:
  /// **'Sức khỏe cây trồng'**
  String get cropHealth;

  /// No description provided for @average.
  ///
  /// In vi, this message translates to:
  /// **'Trung bình'**
  String get average;

  /// No description provided for @highest.
  ///
  /// In vi, this message translates to:
  /// **'Cao nhất'**
  String get highest;

  /// No description provided for @lowest.
  ///
  /// In vi, this message translates to:
  /// **'Thấp nhất'**
  String get lowest;

  /// No description provided for @agriPrices.
  ///
  /// In vi, this message translates to:
  /// **'Giá nông sản'**
  String get agriPrices;

  /// No description provided for @weatherForecast.
  ///
  /// In vi, this message translates to:
  /// **'Dự Báo Thời Tiết'**
  String get weatherForecast;

  /// No description provided for @weatherDesc.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin thời tiết nông nghiệp chi tiết và chính xác'**
  String get weatherDesc;

  /// No description provided for @searchLocationHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm địa điểm...'**
  String get searchLocationHint;

  /// No description provided for @feelsLike.
  ///
  /// In vi, this message translates to:
  /// **'Cảm giác như'**
  String get feelsLike;

  /// No description provided for @humidityLabel.
  ///
  /// In vi, this message translates to:
  /// **'Độ ẩm'**
  String get humidityLabel;

  /// No description provided for @wind.
  ///
  /// In vi, this message translates to:
  /// **'Gió'**
  String get wind;

  /// No description provided for @chanceOfRain.
  ///
  /// In vi, this message translates to:
  /// **'Khả năng mưa'**
  String get chanceOfRain;

  /// No description provided for @detailedForecast.
  ///
  /// In vi, this message translates to:
  /// **'Dự báo chi tiết'**
  String get detailedForecast;

  /// No description provided for @hourlyBtn.
  ///
  /// In vi, this message translates to:
  /// **'Hàng giờ'**
  String get hourlyBtn;

  /// No description provided for @dailyBtn.
  ///
  /// In vi, this message translates to:
  /// **'Hàng ngày'**
  String get dailyBtn;

  /// No description provided for @today.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get today;

  /// No description provided for @aiWeatherAnalysis.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích AI nông vụ'**
  String get aiWeatherAnalysis;

  /// No description provided for @riskLabel.
  ///
  /// In vi, this message translates to:
  /// **'Rủi ro: '**
  String get riskLabel;

  /// No description provided for @aiAnalyzing.
  ///
  /// In vi, this message translates to:
  /// **'AI đang phân tích thời tiết...'**
  String get aiAnalyzing;

  /// No description provided for @noFieldCreated.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có vùng trồng'**
  String get noFieldCreated;

  /// No description provided for @createFieldHint.
  ///
  /// In vi, this message translates to:
  /// **'Hãy tạo vùng trồng trong tab \"Bản đồ\" để xem dự báo rủi ro sâu bệnh'**
  String get createFieldHint;

  /// No description provided for @viewHistory.
  ///
  /// In vi, this message translates to:
  /// **'Xem lịch sử:'**
  String get viewHistory;

  /// No description provided for @years.
  ///
  /// In vi, this message translates to:
  /// **'{count} năm'**
  String years(Object count);

  /// No description provided for @cannotLoadData.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tải dữ liệu'**
  String get cannotLoadData;

  /// No description provided for @unknownError.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi không xác định'**
  String get unknownError;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @activityWarning.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo hoạt động'**
  String get activityWarning;

  /// No description provided for @historyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử xuất hiện ({years} năm)'**
  String historyTitle(Object years);

  /// No description provided for @highRiskWarning.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo Rủi ro Cao'**
  String get highRiskWarning;

  /// No description provided for @highRiskMessage.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu lịch sử cho thấy nguy cơ bùng phát dịch bệnh cao tại vùng này.'**
  String get highRiskMessage;

  /// No description provided for @mediumRisk.
  ///
  /// In vi, this message translates to:
  /// **'Rủi ro Trung bình'**
  String get mediumRisk;

  /// No description provided for @mediumRiskMessage.
  ///
  /// In vi, this message translates to:
  /// **'Một số loài sâu bệnh đã xuất hiện trong những năm gần đây.'**
  String get mediumRiskMessage;

  /// No description provided for @lowRisk.
  ///
  /// In vi, this message translates to:
  /// **'Rủi ro Thấp'**
  String get lowRisk;

  /// No description provided for @lowRiskMessage.
  ///
  /// In vi, this message translates to:
  /// **'Không phát hiện lịch sử dịch bệnh đáng kể trong {years} năm qua.'**
  String lowRiskMessage(Object years);

  /// No description provided for @noWarnings.
  ///
  /// In vi, this message translates to:
  /// **'Không có cảnh báo nào'**
  String get noWarnings;

  /// No description provided for @noHistoryData.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu lịch sử'**
  String get noHistoryData;

  /// No description provided for @detectedPests.
  ///
  /// In vi, this message translates to:
  /// **'Loại sâu bệnh phát hiện'**
  String get detectedPests;

  /// No description provided for @occurrences.
  ///
  /// In vi, this message translates to:
  /// **'{count} lần'**
  String occurrences(Object count);

  /// No description provided for @totalOccurrences.
  ///
  /// In vi, this message translates to:
  /// **'Tổng số lần phát hiện:'**
  String get totalOccurrences;

  /// No description provided for @yearlyChart.
  ///
  /// In vi, this message translates to:
  /// **'Biểu đồ theo năm'**
  String get yearlyChart;

  /// No description provided for @yourFields.
  ///
  /// In vi, this message translates to:
  /// **'Vùng trồng của bạn'**
  String get yourFields;

  /// No description provided for @fieldsManaging.
  ///
  /// In vi, this message translates to:
  /// **'{count} vùng đang quản lý'**
  String fieldsManaging(Object count);

  /// No description provided for @marketTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thị Trường Nông Sản'**
  String get marketTitle;

  /// No description provided for @errorPrefix.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi: '**
  String get errorPrefix;

  /// No description provided for @nameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên'**
  String get nameLabel;

  /// No description provided for @latestPrice.
  ///
  /// In vi, this message translates to:
  /// **'Giá gần nhất'**
  String get latestPrice;

  /// No description provided for @change24h.
  ///
  /// In vi, this message translates to:
  /// **'Thay đổi 24h'**
  String get change24h;

  /// No description provided for @catGrains.
  ///
  /// In vi, this message translates to:
  /// **'Ngũ cốc'**
  String get catGrains;

  /// No description provided for @catFruits.
  ///
  /// In vi, this message translates to:
  /// **'Trái cây'**
  String get catFruits;

  /// No description provided for @catSpices.
  ///
  /// In vi, this message translates to:
  /// **'Gia vị'**
  String get catSpices;

  /// No description provided for @catRubber.
  ///
  /// In vi, this message translates to:
  /// **'Cao su'**
  String get catRubber;

  /// No description provided for @catNuts.
  ///
  /// In vi, this message translates to:
  /// **'Hạt'**
  String get catNuts;

  /// No description provided for @catCoffee.
  ///
  /// In vi, this message translates to:
  /// **'Cà phê'**
  String get catCoffee;

  /// No description provided for @catVegetables.
  ///
  /// In vi, this message translates to:
  /// **'Rau củ'**
  String get catVegetables;

  /// No description provided for @catLegumes.
  ///
  /// In vi, this message translates to:
  /// **'Đậu'**
  String get catLegumes;

  /// No description provided for @catOilseeds.
  ///
  /// In vi, this message translates to:
  /// **'Hạt có dầu'**
  String get catOilseeds;

  /// No description provided for @catSugar.
  ///
  /// In vi, this message translates to:
  /// **'Đường'**
  String get catSugar;

  /// No description provided for @catTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà'**
  String get catTea;

  /// No description provided for @catTobacco.
  ///
  /// In vi, this message translates to:
  /// **'Thuốc lá'**
  String get catTobacco;

  /// No description provided for @catCotton.
  ///
  /// In vi, this message translates to:
  /// **'Bông'**
  String get catCotton;

  /// No description provided for @catAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get catAll;

  /// No description provided for @aiAssistantTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trợ lý AI nông nghiệp'**
  String get aiAssistantTitle;

  /// No description provided for @newChat.
  ///
  /// In vi, this message translates to:
  /// **'Cuộc trò chuyện mới'**
  String get newChat;

  /// No description provided for @clearChatHistory.
  ///
  /// In vi, this message translates to:
  /// **'Xoá lịch sử trò chuyện hiện tại?'**
  String get clearChatHistory;

  /// No description provided for @askAboutCrops.
  ///
  /// In vi, this message translates to:
  /// **'Hỏi về cây trồng, bệnh hại...'**
  String get askAboutCrops;

  /// No description provided for @askCrops1.
  ///
  /// In vi, this message translates to:
  /// **'Cách phòng trừ sâu bệnh lúa?'**
  String get askCrops1;

  /// No description provided for @askCrops2.
  ///
  /// In vi, this message translates to:
  /// **'Lịch tưới tiêu như thế nào?'**
  String get askCrops2;

  /// No description provided for @askCrops3.
  ///
  /// In vi, this message translates to:
  /// **'Cách cải tạo đất chua?'**
  String get askCrops3;

  /// No description provided for @askCrops4.
  ///
  /// In vi, this message translates to:
  /// **'Thời điểm bón phân NPK?'**
  String get askCrops4;

  /// No description provided for @askCrops5.
  ///
  /// In vi, this message translates to:
  /// **'Nhận biết bệnh đạo ôn?'**
  String get askCrops5;

  /// No description provided for @aiWelcome.
  ///
  /// In vi, this message translates to:
  /// **'👋 Xin chào! Tôi là **AgriBot** – trợ lý AI nông nghiệp của bạn.\n\nTôi có thể giúp bạn:\n  • 🌱 Tư vấn chăm sóc cây trồng\n  • 🦠 Nhận biết và phòng trừ bệnh hại\n  • 🌤️ Lời khuyên dựa trên thời tiết\n  • 🧪 Cải tạo đất và bón phân\n\nHãy đặt câu hỏi nhé!'**
  String get aiWelcome;

  /// No description provided for @analyzeNow.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích ngay'**
  String get analyzeNow;

  /// No description provided for @analyzingDisease.
  ///
  /// In vi, this message translates to:
  /// **'Đang phân tích bệnh tật'**
  String get analyzingDisease;

  /// No description provided for @waitAnalyzing.
  ///
  /// In vi, this message translates to:
  /// **'Chờ chút, hệ thống sẽ trả về kết quả chính xác nhất'**
  String get waitAnalyzing;

  /// No description provided for @diseaseDetected.
  ///
  /// In vi, this message translates to:
  /// **'Bệnh tật phát hiện'**
  String get diseaseDetected;

  /// No description provided for @accuracy.
  ///
  /// In vi, this message translates to:
  /// **'Độ chính xác'**
  String get accuracy;

  /// No description provided for @severity.
  ///
  /// In vi, this message translates to:
  /// **'Mức độ'**
  String get severity;

  /// No description provided for @description.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả'**
  String get description;

  /// No description provided for @symptoms.
  ///
  /// In vi, this message translates to:
  /// **'Triệu chứng'**
  String get symptoms;

  /// No description provided for @treatment.
  ///
  /// In vi, this message translates to:
  /// **'Cách điều trị'**
  String get treatment;

  /// No description provided for @prevention.
  ///
  /// In vi, this message translates to:
  /// **'Cách phòng ngừa'**
  String get prevention;

  /// No description provided for @analyzeAnother.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích ảnh khác'**
  String get analyzeAnother;

  /// No description provided for @insightsTitle.
  ///
  /// In vi, this message translates to:
  /// **'📊 Nhận xét'**
  String get insightsTitle;

  /// No description provided for @recommendationsTitle.
  ///
  /// In vi, this message translates to:
  /// **'💡 Khuyến nghị'**
  String get recommendationsTitle;

  /// No description provided for @totalFieldsCount.
  ///
  /// In vi, this message translates to:
  /// **'Tổng vùng trồng'**
  String get totalFieldsCount;

  /// No description provided for @unitField.
  ///
  /// In vi, this message translates to:
  /// **'vùng'**
  String get unitField;

  /// No description provided for @totalArea.
  ///
  /// In vi, this message translates to:
  /// **'Tổng diện tích'**
  String get totalArea;

  /// No description provided for @averageNDVI.
  ///
  /// In vi, this message translates to:
  /// **'NDVI trung bình'**
  String get averageNDVI;

  /// No description provided for @rainfall.
  ///
  /// In vi, this message translates to:
  /// **'Mưa'**
  String get rainfall;

  /// No description provided for @soilMoisture.
  ///
  /// In vi, this message translates to:
  /// **'Ẩm đất'**
  String get soilMoisture;

  /// No description provided for @unknown.
  ///
  /// In vi, this message translates to:
  /// **'Không xác định'**
  String get unknown;

  /// No description provided for @alerts.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo'**
  String get alerts;

  /// No description provided for @notificationsUnit.
  ///
  /// In vi, this message translates to:
  /// **'thông báo'**
  String get notificationsUnit;

  /// No description provided for @aiAnalysisTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích AI'**
  String get aiAnalysisTitle;

  /// No description provided for @aiAnalysisSub.
  ///
  /// In vi, this message translates to:
  /// **'AgriBot phân tích dữ liệu nông trại'**
  String get aiAnalysisSub;

  /// No description provided for @analyze.
  ///
  /// In vi, this message translates to:
  /// **'Phân tích'**
  String get analyze;

  /// No description provided for @currentWeather.
  ///
  /// In vi, this message translates to:
  /// **'Thời tiết hiện tại'**
  String get currentWeather;

  /// No description provided for @fieldStatusTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tình trạng vùng trồng'**
  String get fieldStatusTitle;

  /// No description provided for @seeAll.
  ///
  /// In vi, this message translates to:
  /// **'Xem tất cả'**
  String get seeAll;

  /// No description provided for @soilMoisture7Days.
  ///
  /// In vi, this message translates to:
  /// **'Độ ẩm đất (7 ngày)'**
  String get soilMoisture7Days;

  /// No description provided for @recentActivities.
  ///
  /// In vi, this message translates to:
  /// **'Hoạt động gần đây'**
  String get recentActivities;

  /// No description provided for @diseaseDiagnosis.
  ///
  /// In vi, this message translates to:
  /// **'Chẩn đoán bệnh'**
  String get diseaseDiagnosis;

  /// No description provided for @riskForecast.
  ///
  /// In vi, this message translates to:
  /// **'Dự báo rủi ro'**
  String get riskForecast;

  /// No description provided for @monitorCropHealth.
  ///
  /// In vi, this message translates to:
  /// **'Giám sát sức khỏe cây trồng'**
  String get monitorCropHealth;

  /// No description provided for @detectDiseaseAi.
  ///
  /// In vi, this message translates to:
  /// **'Phát hiện bệnh tật bằng trí tuệ nhân tạo'**
  String get detectDiseaseAi;

  /// No description provided for @uploadImageAnalyze.
  ///
  /// In vi, this message translates to:
  /// **'Tải lên ảnh cây trồng để phân tích bệnh tật'**
  String get uploadImageAnalyze;

  /// No description provided for @takeClearPhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chụp ảnh rõ nét lá, thân hoặc trái cây để được kết quả chính xác'**
  String get takeClearPhoto;

  /// No description provided for @selectPhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ảnh'**
  String get selectPhoto;

  /// No description provided for @takePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chụp ảnh'**
  String get takePhoto;

  /// No description provided for @aiAssistant.
  ///
  /// In vi, this message translates to:
  /// **'Trợ lý AI nông nghiệp'**
  String get aiAssistant;

  /// No description provided for @hoursAgo.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ trước'**
  String hoursAgo(Object hours);

  /// No description provided for @daysAgo.
  ///
  /// In vi, this message translates to:
  /// **'{days} ngày trước'**
  String daysAgo(Object days);

  /// No description provided for @pickField.
  ///
  /// In vi, this message translates to:
  /// **'Chọn vùng trồng'**
  String get pickField;

  /// No description provided for @selectFieldHint.
  ///
  /// In vi, this message translates to:
  /// **'Chọn một vùng trồng để xem chi tiết'**
  String get selectFieldHint;

  /// No description provided for @noNdviHistory.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu lịch sử NDVI'**
  String get noNdviHistory;

  /// No description provided for @ndviChart.
  ///
  /// In vi, this message translates to:
  /// **'Biểu đồ NDVI'**
  String get ndviChart;

  /// No description provided for @dataPoints.
  ///
  /// In vi, this message translates to:
  /// **'{count} điểm dữ liệu'**
  String dataPoints(Object count);

  /// No description provided for @noSoilData.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có dữ liệu đất cho khu vực này'**
  String get noSoilData;

  /// No description provided for @soilDataTitle.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu đất (gần nhất)'**
  String get soilDataTitle;

  /// No description provided for @provinceCity.
  ///
  /// In vi, this message translates to:
  /// **'Tỉnh/TP'**
  String get provinceCity;

  /// No description provided for @distance.
  ///
  /// In vi, this message translates to:
  /// **'Khoảng cách'**
  String get distance;

  /// No description provided for @soilMoisturePercent.
  ///
  /// In vi, this message translates to:
  /// **'Độ ẩm (%)'**
  String get soilMoisturePercent;

  /// No description provided for @soilType.
  ///
  /// In vi, this message translates to:
  /// **'Loại đất'**
  String get soilType;

  /// No description provided for @recommendedCrops.
  ///
  /// In vi, this message translates to:
  /// **'Cây trồng khuyến nghị'**
  String get recommendedCrops;

  /// No description provided for @fieldInfo.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin vùng trồng'**
  String get fieldInfo;

  /// No description provided for @fieldName.
  ///
  /// In vi, this message translates to:
  /// **'Tên'**
  String get fieldName;

  /// No description provided for @cropType.
  ///
  /// In vi, this message translates to:
  /// **'Loại cây trồng'**
  String get cropType;

  /// No description provided for @ndviStatus.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái NDVI'**
  String get ndviStatus;

  /// No description provided for @moistureStatus.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái độ ẩm'**
  String get moistureStatus;

  /// No description provided for @mapLayers.
  ///
  /// In vi, this message translates to:
  /// **'Lớp bản đồ'**
  String get mapLayers;

  /// No description provided for @layerSatellite.
  ///
  /// In vi, this message translates to:
  /// **'Vệ tinh'**
  String get layerSatellite;

  /// No description provided for @layerStreet.
  ///
  /// In vi, this message translates to:
  /// **'Đường phố'**
  String get layerStreet;

  /// No description provided for @layerTerrain.
  ///
  /// In vi, this message translates to:
  /// **'Địa hình'**
  String get layerTerrain;

  /// No description provided for @save.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get save;

  /// No description provided for @cropRice.
  ///
  /// In vi, this message translates to:
  /// **'Lúa'**
  String get cropRice;

  /// No description provided for @cropFruit.
  ///
  /// In vi, this message translates to:
  /// **'Cây ăn trái'**
  String get cropFruit;

  /// No description provided for @cropIndustrial.
  ///
  /// In vi, this message translates to:
  /// **'Cây công nghiệp'**
  String get cropIndustrial;

  /// No description provided for @cropVegetable.
  ///
  /// In vi, this message translates to:
  /// **'Rau màu'**
  String get cropVegetable;

  /// No description provided for @cropOther.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get cropOther;

  /// No description provided for @enterFieldName.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng nhập tên vùng trồng!'**
  String get enterFieldName;

  /// No description provided for @fieldAdded.
  ///
  /// In vi, this message translates to:
  /// **'✅ Đã thêm vùng trồng mới!'**
  String get fieldAdded;

  /// No description provided for @editField.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa Vùng trồng'**
  String get editField;

  /// No description provided for @fieldUpdated.
  ///
  /// In vi, this message translates to:
  /// **'✅ Đã cập nhật vùng trồng!'**
  String get fieldUpdated;

  /// No description provided for @updateFailed.
  ///
  /// In vi, this message translates to:
  /// **'❌ Không thể cập nhật vùng trồng'**
  String get updateFailed;

  /// No description provided for @confirmDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận xóa'**
  String get confirmDelete;

  /// No description provided for @deleteConfirmMsg.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc chắn muốn xóa vùng trồng \"{name}\"?'**
  String deleteConfirmMsg(Object name);

  /// No description provided for @deleteWarning.
  ///
  /// In vi, this message translates to:
  /// **'Hành động này không thể hoàn tác. Tất cả dữ liệu liên quan đến vùng trồng sẽ bị xóa.'**
  String get deleteWarning;

  /// No description provided for @fieldDeleted.
  ///
  /// In vi, this message translates to:
  /// **'✅ Đã xóa vùng trồng!'**
  String get fieldDeleted;

  /// No description provided for @deleteFailed.
  ///
  /// In vi, this message translates to:
  /// **'❌ Không thể xóa vùng trồng'**
  String get deleteFailed;

  /// No description provided for @adminPanelTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quản Trị Hệ Thống'**
  String get adminPanelTitle;

  /// No description provided for @totalUsers.
  ///
  /// In vi, this message translates to:
  /// **'Tổng Người Dùng'**
  String get totalUsers;

  /// No description provided for @activeUsers.
  ///
  /// In vi, this message translates to:
  /// **'Đang Hoạt Động'**
  String get activeUsers;

  /// No description provided for @inactiveUsers.
  ///
  /// In vi, this message translates to:
  /// **'Không Hoạt Động'**
  String get inactiveUsers;

  /// No description provided for @superusers.
  ///
  /// In vi, this message translates to:
  /// **'Quản Trị Viên'**
  String get superusers;

  /// No description provided for @overview.
  ///
  /// In vi, this message translates to:
  /// **'Tổng quan'**
  String get overview;

  /// No description provided for @users.
  ///
  /// In vi, this message translates to:
  /// **'Người Dùng'**
  String get users;

  /// No description provided for @fields.
  ///
  /// In vi, this message translates to:
  /// **'Vùng Trồng'**
  String get fields;

  /// No description provided for @searchUserHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm theo email, tên người dùng...'**
  String get searchUserHint;

  /// No description provided for @status.
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái'**
  String get status;

  /// No description provided for @createdAt.
  ///
  /// In vi, this message translates to:
  /// **'Ngày tạo'**
  String get createdAt;

  /// No description provided for @actions.
  ///
  /// In vi, this message translates to:
  /// **'Hành động'**
  String get actions;

  /// No description provided for @activeStatus.
  ///
  /// In vi, this message translates to:
  /// **'Hoạt động'**
  String get activeStatus;

  /// No description provided for @inactiveStatus.
  ///
  /// In vi, this message translates to:
  /// **'Không hoạt động'**
  String get inactiveStatus;

  /// No description provided for @deactivate.
  ///
  /// In vi, this message translates to:
  /// **'Vô hiệu hóa'**
  String get deactivate;

  /// No description provided for @activate.
  ///
  /// In vi, this message translates to:
  /// **'Kích hoạt'**
  String get activate;

  /// No description provided for @deleteUserConfirmMsg.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc chắn muốn xóa người dùng \"{username}\"?\n\nHành động này không thể hoàn tác.'**
  String deleteUserConfirmMsg(Object username);

  /// No description provided for @deleteSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã xóa người dùng thành công'**
  String get deleteSuccess;

  /// No description provided for @updateStatusSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Đã cập nhật trạng thái thành công'**
  String get updateStatusSuccess;

  /// No description provided for @noFieldsFound.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có vùng trồng nào'**
  String get noFieldsFound;

  /// No description provided for @ownerLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chủ sở hữu: '**
  String get ownerLabel;

  /// No description provided for @areaLabel.
  ///
  /// In vi, this message translates to:
  /// **'Diện tích: '**
  String get areaLabel;

  /// No description provided for @viewOnMap.
  ///
  /// In vi, this message translates to:
  /// **'Xem chi tiết trên bản đồ'**
  String get viewOnMap;

  /// No description provided for @cropDistribution.
  ///
  /// In vi, this message translates to:
  /// **'Phân Bố Loại Cây Trồng'**
  String get cropDistribution;

  /// No description provided for @loadMore.
  ///
  /// In vi, this message translates to:
  /// **'Tải thêm'**
  String get loadMore;

  /// No description provided for @confirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get confirm;

  /// No description provided for @usernameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên người dùng'**
  String get usernameLabel;

  /// No description provided for @fullNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên'**
  String get fullNameLabel;

  /// No description provided for @locationNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy vị trí vùng trồng này'**
  String get locationNotFound;

  /// No description provided for @page.
  ///
  /// In vi, this message translates to:
  /// **'Trang'**
  String get page;

  /// No description provided for @refresh.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới'**
  String get refresh;

  /// No description provided for @search.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm'**
  String get search;

  /// No description provided for @userNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy người dùng'**
  String get userNotFound;

  /// No description provided for @adminRole.
  ///
  /// In vi, this message translates to:
  /// **'Quản trị viên'**
  String get adminRole;

  /// No description provided for @updateStatusFailed.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật trạng thái thất bại'**
  String get updateStatusFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
