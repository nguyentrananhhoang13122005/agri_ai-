// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get home => 'Trang chủ';

  @override
  String get map => 'Bản đồ';

  @override
  String get diagnosis => 'Chẩn đoán';

  @override
  String get market => 'Thị trường';

  @override
  String get profile => 'Cá nhân';

  @override
  String get agribot => 'AgriBot';

  @override
  String get settings => 'Cài đặt';

  @override
  String get farmMapTitle => 'Bản đồ nông trại';

  @override
  String get drawField => 'Vẽ Vùng Trồng';

  @override
  String get manageFields => 'Quản lý Vùng trồng';

  @override
  String get select4Points => 'Chọn 4 điểm trên bản đồ';

  @override
  String pointsSelected(Object count) {
    return '$count/4 điểm đã chọn';
  }

  @override
  String get drawingMode => 'Chế độ vẽ vùng trồng';

  @override
  String touchRemainingPoints(Object count) {
    return 'Chạm $count điểm còn lại';
  }

  @override
  String healthyFields(Object count) {
    return '$count khỏe mạnh';
  }

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get delete => 'Xóa';

  @override
  String get fieldInfoTitle => 'Thông tin Vùng trồng';

  @override
  String get fieldDrawn => 'Vùng trồng đã được vẽ';

  @override
  String estimatedArea(Object area) {
    return 'Diện tích ước tính: $area ha';
  }

  @override
  String get fieldNameLabel => 'Tên vùng trồng *';

  @override
  String get fieldNameHint => 'VD: Vùng lúa A1';

  @override
  String get navStats => 'Thống kê';

  @override
  String get navCalendar => 'Lịch';

  @override
  String get navPrices => 'Giá';

  @override
  String get priceDetailTitle => 'Chi Tiết Giá';

  @override
  String get dataNotFound => 'Không tìm thấy dữ liệu';

  @override
  String get goBack => 'Quay lại';

  @override
  String get highestPrice => 'Giá cao nhất';

  @override
  String get lowestPrice => 'Giá thấp nhất';

  @override
  String get recentPriceHistory => 'Lịch sử giá gần đây';

  @override
  String get dateLabel => 'Ngày';

  @override
  String get priceLabel => 'Giá';

  @override
  String get noChartData => 'Không có dữ liệu biểu đồ';

  @override
  String get personalInfo => 'Thông tin cá nhân';

  @override
  String get notifications => 'Thông báo';

  @override
  String get changePassword => 'Đổi mật khẩu';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get english => 'Tiếng Anh';

  @override
  String get logout => 'Đăng xuất';

  @override
  String get logoutConfirmMsg => 'Bạn có chắc chắn muốn đăng xuất?';

  @override
  String get cancel => 'Hủy';

  @override
  String get version => 'Phiên bản';

  @override
  String get hello => 'Xin chào,';

  @override
  String get defaultUser => 'Người dùng';

  @override
  String get dashboard => 'Bảng điều khiển';

  @override
  String get yourFarm => 'Trang trại của bạn';

  @override
  String get weather => 'Thời tiết';

  @override
  String get pestAlerts => 'Cảnh báo sâu bệnh';

  @override
  String get cropPlan => 'Kế hoạch mùa vụ';

  @override
  String get tasksToday => 'Công việc cần làm hôm nay:';

  @override
  String get cropHealth => 'Sức khỏe cây trồng';

  @override
  String get average => 'Trung bình';

  @override
  String get highest => 'Cao nhất';

  @override
  String get lowest => 'Thấp nhất';

  @override
  String get agriPrices => 'Giá nông sản';

  @override
  String get weatherForecast => 'Dự Báo Thời Tiết';

  @override
  String get weatherDesc =>
      'Thông tin thời tiết nông nghiệp chi tiết và chính xác';

  @override
  String get searchLocationHint => 'Tìm kiếm địa điểm...';

  @override
  String get feelsLike => 'Cảm giác như';

  @override
  String get humidityLabel => 'Độ ẩm';

  @override
  String get wind => 'Gió';

  @override
  String get chanceOfRain => 'Khả năng mưa';

  @override
  String get detailedForecast => 'Dự báo chi tiết';

  @override
  String get hourlyBtn => 'Hàng giờ';

  @override
  String get dailyBtn => 'Hàng ngày';

  @override
  String get today => 'Hôm nay';

  @override
  String get aiWeatherAnalysis => 'Phân tích AI nông vụ';

  @override
  String get riskLabel => 'Rủi ro: ';

  @override
  String get aiAnalyzing => 'AI đang phân tích thời tiết...';

  @override
  String get noFieldCreated => 'Chưa có vùng trồng';

  @override
  String get createFieldHint =>
      'Hãy tạo vùng trồng trong tab \"Bản đồ\" để xem dự báo rủi ro sâu bệnh';

  @override
  String get viewHistory => 'Xem lịch sử:';

  @override
  String years(Object count) {
    return '$count năm';
  }

  @override
  String get cannotLoadData => 'Không thể tải dữ liệu';

  @override
  String get unknownError => 'Đã xảy ra lỗi không xác định';

  @override
  String get retry => 'Thử lại';

  @override
  String get activityWarning => 'Cảnh báo hoạt động';

  @override
  String historyTitle(Object years) {
    return 'Lịch sử xuất hiện ($years năm)';
  }

  @override
  String get highRiskWarning => 'Cảnh báo Rủi ro Cao';

  @override
  String get highRiskMessage =>
      'Dữ liệu lịch sử cho thấy nguy cơ bùng phát dịch bệnh cao tại vùng này.';

  @override
  String get mediumRisk => 'Rủi ro Trung bình';

  @override
  String get mediumRiskMessage =>
      'Một số loài sâu bệnh đã xuất hiện trong những năm gần đây.';

  @override
  String get lowRisk => 'Rủi ro Thấp';

  @override
  String lowRiskMessage(Object years) {
    return 'Không phát hiện lịch sử dịch bệnh đáng kể trong $years năm qua.';
  }

  @override
  String get noWarnings => 'Không có cảnh báo nào';

  @override
  String get noHistoryData => 'Chưa có dữ liệu lịch sử';

  @override
  String get detectedPests => 'Loại sâu bệnh phát hiện';

  @override
  String occurrences(Object count) {
    return '$count lần';
  }

  @override
  String get totalOccurrences => 'Tổng số lần phát hiện:';

  @override
  String get yearlyChart => 'Biểu đồ theo năm';

  @override
  String get yourFields => 'Vùng trồng của bạn';

  @override
  String fieldsManaging(Object count) {
    return '$count vùng đang quản lý';
  }

  @override
  String get marketTitle => 'Thị Trường Nông Sản';

  @override
  String get errorPrefix => 'Lỗi: ';

  @override
  String get nameLabel => 'Tên';

  @override
  String get latestPrice => 'Giá gần nhất';

  @override
  String get change24h => 'Thay đổi 24h';

  @override
  String get catGrains => 'Ngũ cốc';

  @override
  String get catFruits => 'Trái cây';

  @override
  String get catSpices => 'Gia vị';

  @override
  String get catRubber => 'Cao su';

  @override
  String get catNuts => 'Hạt';

  @override
  String get catCoffee => 'Cà phê';

  @override
  String get catVegetables => 'Rau củ';

  @override
  String get catLegumes => 'Đậu';

  @override
  String get catOilseeds => 'Hạt có dầu';

  @override
  String get catSugar => 'Đường';

  @override
  String get catTea => 'Trà';

  @override
  String get catTobacco => 'Thuốc lá';

  @override
  String get catCotton => 'Bông';

  @override
  String get catAll => 'Tất cả';

  @override
  String get aiAssistantTitle => 'Trợ lý AI nông nghiệp';

  @override
  String get newChat => 'Cuộc trò chuyện mới';

  @override
  String get clearChatHistory => 'Xoá lịch sử trò chuyện hiện tại?';

  @override
  String get askAboutCrops => 'Hỏi về cây trồng, bệnh hại...';

  @override
  String get askCrops1 => 'Cách phòng trừ sâu bệnh lúa?';

  @override
  String get askCrops2 => 'Lịch tưới tiêu như thế nào?';

  @override
  String get askCrops3 => 'Cách cải tạo đất chua?';

  @override
  String get askCrops4 => 'Thời điểm bón phân NPK?';

  @override
  String get askCrops5 => 'Nhận biết bệnh đạo ôn?';

  @override
  String get aiWelcome =>
      '👋 Xin chào! Tôi là **AgriBot** – trợ lý AI nông nghiệp của bạn.\n\nTôi có thể giúp bạn:\n  • 🌱 Tư vấn chăm sóc cây trồng\n  • 🦠 Nhận biết và phòng trừ bệnh hại\n  • 🌤️ Lời khuyên dựa trên thời tiết\n  • 🧪 Cải tạo đất và bón phân\n\nHãy đặt câu hỏi nhé!';

  @override
  String get analyzeNow => 'Phân tích ngay';

  @override
  String get analyzingDisease => 'Đang phân tích bệnh tật';

  @override
  String get waitAnalyzing =>
      'Chờ chút, hệ thống sẽ trả về kết quả chính xác nhất';

  @override
  String get diseaseDetected => 'Bệnh tật phát hiện';

  @override
  String get accuracy => 'Độ chính xác';

  @override
  String get severity => 'Mức độ';

  @override
  String get description => 'Mô tả';

  @override
  String get symptoms => 'Triệu chứng';

  @override
  String get treatment => 'Cách điều trị';

  @override
  String get prevention => 'Cách phòng ngừa';

  @override
  String get analyzeAnother => 'Phân tích ảnh khác';

  @override
  String get insightsTitle => '📊 Nhận xét';

  @override
  String get recommendationsTitle => '💡 Khuyến nghị';

  @override
  String get totalFieldsCount => 'Tổng vùng trồng';

  @override
  String get unitField => 'vùng';

  @override
  String get totalArea => 'Tổng diện tích';

  @override
  String get averageNDVI => 'NDVI trung bình';

  @override
  String get rainfall => 'Mưa';

  @override
  String get soilMoisture => 'Ẩm đất';

  @override
  String get unknown => 'Không xác định';

  @override
  String get alerts => 'Cảnh báo';

  @override
  String get notificationsUnit => 'thông báo';

  @override
  String get aiAnalysisTitle => 'Phân tích AI';

  @override
  String get aiAnalysisSub => 'AgriBot phân tích dữ liệu nông trại';

  @override
  String get analyze => 'Phân tích';

  @override
  String get currentWeather => 'Thời tiết hiện tại';

  @override
  String get fieldStatusTitle => 'Tình trạng vùng trồng';

  @override
  String get seeAll => 'Xem tất cả';

  @override
  String get soilMoisture7Days => 'Độ ẩm đất (7 ngày)';

  @override
  String get recentActivities => 'Hoạt động gần đây';

  @override
  String get diseaseDiagnosis => 'Chẩn đoán bệnh';

  @override
  String get riskForecast => 'Dự báo rủi ro';

  @override
  String get monitorCropHealth => 'Giám sát sức khỏe cây trồng';

  @override
  String get detectDiseaseAi => 'Phát hiện bệnh tật bằng trí tuệ nhân tạo';

  @override
  String get uploadImageAnalyze =>
      'Tải lên ảnh cây trồng để phân tích bệnh tật';

  @override
  String get takeClearPhoto =>
      'Chụp ảnh rõ nét lá, thân hoặc trái cây để được kết quả chính xác';

  @override
  String get selectPhoto => 'Chọn ảnh';

  @override
  String get takePhoto => 'Chụp ảnh';

  @override
  String get aiAssistant => 'Trợ lý AI nông nghiệp';

  @override
  String hoursAgo(Object hours) {
    return '$hours giờ trước';
  }

  @override
  String daysAgo(Object days) {
    return '$days ngày trước';
  }

  @override
  String get pickField => 'Chọn vùng trồng';

  @override
  String get selectFieldHint => 'Chọn một vùng trồng để xem chi tiết';

  @override
  String get noNdviHistory => 'Chưa có dữ liệu lịch sử NDVI';

  @override
  String get ndviChart => 'Biểu đồ NDVI';

  @override
  String dataPoints(Object count) {
    return '$count điểm dữ liệu';
  }

  @override
  String get noSoilData => 'Chưa có dữ liệu đất cho khu vực này';

  @override
  String get soilDataTitle => 'Dữ liệu đất (gần nhất)';

  @override
  String get provinceCity => 'Tỉnh/TP';

  @override
  String get distance => 'Khoảng cách';

  @override
  String get soilMoisturePercent => 'Độ ẩm (%)';

  @override
  String get soilType => 'Loại đất';

  @override
  String get recommendedCrops => 'Cây trồng khuyến nghị';

  @override
  String get fieldInfo => 'Thông tin vùng trồng';

  @override
  String get fieldName => 'Tên';

  @override
  String get cropType => 'Loại cây trồng';

  @override
  String get ndviStatus => 'Trạng thái NDVI';

  @override
  String get moistureStatus => 'Trạng thái độ ẩm';

  @override
  String get mapLayers => 'Lớp bản đồ';

  @override
  String get layerSatellite => 'Vệ tinh';

  @override
  String get layerStreet => 'Đường phố';

  @override
  String get layerTerrain => 'Địa hình';

  @override
  String get save => 'Lưu';

  @override
  String get cropRice => 'Lúa';

  @override
  String get cropFruit => 'Cây ăn trái';

  @override
  String get cropIndustrial => 'Cây công nghiệp';

  @override
  String get cropVegetable => 'Rau màu';

  @override
  String get cropOther => 'Khác';

  @override
  String get enterFieldName => 'Vui lòng nhập tên vùng trồng!';

  @override
  String get fieldAdded => '✅ Đã thêm vùng trồng mới!';

  @override
  String get editField => 'Chỉnh sửa Vùng trồng';

  @override
  String get fieldUpdated => '✅ Đã cập nhật vùng trồng!';

  @override
  String get updateFailed => '❌ Không thể cập nhật vùng trồng';

  @override
  String get confirmDelete => 'Xác nhận xóa';

  @override
  String deleteConfirmMsg(Object name) {
    return 'Bạn có chắc chắn muốn xóa vùng trồng \"$name\"?';
  }

  @override
  String get deleteWarning =>
      'Hành động này không thể hoàn tác. Tất cả dữ liệu liên quan đến vùng trồng sẽ bị xóa.';

  @override
  String get fieldDeleted => '✅ Đã xóa vùng trồng!';

  @override
  String get deleteFailed => '❌ Không thể xóa vùng trồng';

  @override
  String get adminPanelTitle => 'Quản Trị Hệ Thống';

  @override
  String get totalUsers => 'Tổng Người Dùng';

  @override
  String get activeUsers => 'Đang Hoạt Động';

  @override
  String get inactiveUsers => 'Không Hoạt Động';

  @override
  String get superusers => 'Quản Trị Viên';

  @override
  String get overview => 'Tổng quan';

  @override
  String get users => 'Người Dùng';

  @override
  String get fields => 'Vùng Trồng';

  @override
  String get searchUserHint => 'Tìm kiếm theo email, tên người dùng...';

  @override
  String get status => 'Trạng thái';

  @override
  String get createdAt => 'Ngày tạo';

  @override
  String get actions => 'Hành động';

  @override
  String get activeStatus => 'Hoạt động';

  @override
  String get inactiveStatus => 'Không hoạt động';

  @override
  String get deactivate => 'Vô hiệu hóa';

  @override
  String get activate => 'Kích hoạt';

  @override
  String deleteUserConfirmMsg(Object username) {
    return 'Bạn có chắc chắn muốn xóa người dùng \"$username\"?\n\nHành động này không thể hoàn tác.';
  }

  @override
  String get deleteSuccess => 'Đã xóa người dùng thành công';

  @override
  String get updateStatusSuccess => 'Đã cập nhật trạng thái thành công';

  @override
  String get noFieldsFound => 'Chưa có vùng trồng nào';

  @override
  String get ownerLabel => 'Chủ sở hữu: ';

  @override
  String get areaLabel => 'Diện tích: ';

  @override
  String get viewOnMap => 'Xem chi tiết trên bản đồ';

  @override
  String get cropDistribution => 'Phân Bố Loại Cây Trồng';

  @override
  String get loadMore => 'Tải thêm';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get usernameLabel => 'Tên người dùng';

  @override
  String get fullNameLabel => 'Họ và tên';

  @override
  String get locationNotFound => 'Không tìm thấy vị trí vùng trồng này';

  @override
  String get page => 'Trang';

  @override
  String get refresh => 'Làm mới';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get userNotFound => 'Không tìm thấy người dùng';

  @override
  String get adminRole => 'Quản trị viên';

  @override
  String get updateStatusFailed => 'Cập nhật trạng thái thất bại';
}
