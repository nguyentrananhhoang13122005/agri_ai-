extension MockTranslation on String {
  String tr(String locale) {
    if (locale == 'vi') return this;
    // Normalize whitespace (replace tabs, newlines, non-breaking spaces with regular space)
    String txt = this.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (txt.isEmpty) return this;
    
    // 1. Map chính xác các cụm từ đầy đủ (Ưu tiên cao nhất)
    final exactMap = {
      'Gạo 5% tấm': '5% broken rice',
      'Cà phê Robusta': 'Robusta Coffee',
      'Coffee Robusta': 'Robusta Coffee',
      'Hồ tiêu đen': 'Black Pepper',
      'Cao su mủ nước': 'Liquid Rubber',
      'Hạt điều nhân': 'Cashew Kernels',
      'Thanh long ruột đỏ': 'Red Dragon Fruit',
      'Xoài Cát Hòa Lộc': 'Hoa Loc Mango',
      'Ớt chỉ thiên': 'Bird\'s eye chili',
      'Lúa (IR 50404)': 'Rice (IR 50404)',
      'Cánh đồng lúa Hà Nội': 'Hanoi Rice Field',
      'Vườn cà phê Đắk Lắk': 'Dak Lak Coffee Farm',
      'Vườn thanh long Bình Thuận': 'Binh Thuan Dragon Fruit Farm',
      'Cập nhật dữ liệu vệ tinh': 'Satellite Data Updated',
      'Dữ liệu NDVI mới đã được cập nhật cho tất cả vùng trồng': 'New NDVI data updated for all planting zones',
      'Cảnh báo độ ẩm đất thấp': 'Low Soil Moisture Warning',
      'Vùng trồng C3 có độ ẩm đất dưới ngưỡng khuyến nghị': 'Field C3 soil moisture below recommended threshold',
      'Hoàn thành phân tích': 'Analysis Completed',
      'Phân tích sức khỏe cây trồng tháng 9 đã hoàn tất': 'September crop health analysis completed',
      'Phát hiện sâu bệnh': 'Pest Detected',
      'Vùng trồng E5 phát hiện dấu hiệu sâu bệnh': 'Field E5 shows signs of pest infestation',
      'Rầy nâu bùng phát': 'Brown planthopper outbreak',
      'Nguy cơ cao - Cần phun thuốc ngay': 'High Risk - Spray required immediately',
      'Sâu đục thân': 'Stem borer',
      'Cảnh báo mức độ vừa': 'Moderate warning',
      '2 giờ trước': '2 hours ago',
      'Hôm qua': 'Yesterday',
      'Đất phèn nhẹ': 'Lightly acidic soil',
      'Đất phèn': 'Acid sulfate soil',
      'Đất mặn': 'Saline soil',
      'Đất phù sa': 'Alluvial soil',
      'Đất xám bạc màu': 'Grey degraded soil',
      'Đất feralit đỏ vàng': 'Reddish-yellow feralit soil',
      'Lúa nước': 'Rice',
      'Cây ăn trái': 'Fruit Trees',
      'Cây công nghiệp': 'Industrial Crops',
      'Rau màu': 'Vegetables',
      'Khác': 'Other',
      'Thanh long': 'Dragon Fruit',
      'Cà phê': 'Coffee',
    };

    if (exactMap.containsKey(txt)) return exactMap[txt]!;
    
    // Case-insensitive match after normalization
    String lowerTxt = txt.toLowerCase();
    for (var entry in exactMap.entries) {
      if (entry.key.toLowerCase() == lowerTxt) return entry.value;
    }

    // 2. Thay thế từng phần (Fallback)
    txt = txt.replaceAll('Vùng trồng ', 'Field ')
        .replaceAll('Cánh đồng', 'Field')
        .replaceAll('Lúa nước', 'Wet rice')
        .replaceAll('Lúa', 'Rice')
        .replaceAll('Cà phê', 'Coffee')
        .replaceAll('Thanh long', 'Dragon Fruit')
        .replaceAll('Tốt', 'Good')
        .replaceAll('Rất tốt', 'Excellent')
        .replaceAll('Khá', 'Fair')
        .replaceAll('Trung bình', 'Average')
        .replaceAll('Kém', 'Poor')
        .replaceAll('Đủ ẩm', 'Sufficient moisture')
        .replaceAll('Thiếu nước', 'Water shortage')
        .replaceAll('Dư nước', 'Excess water')
        .replaceAll('Chưa có dữ liệu', 'No data')
        .replaceAll('Chưa xác định', 'Unknown')
        .replaceAll('Khác', 'Other')
        .replaceAll('Không rõ', 'Unknown')
        .replaceAll('Cảnh báo', 'Warning')
        .replaceAll('Nguy hiểm', 'Critical')
        .replaceAll('Cây ăn quả ôn đới', 'Temperate fruit trees')
        .replaceAll('Cây ăn trái', 'Fruit trees')
        .replaceAll('Rau màu', 'Vegetables')
        .replaceAll('Chè', 'Tea')
        .replaceAll('Ngô', 'Maize')
        .replaceAll('Hà Nội', 'Hanoi')
        .replaceAll('Đắk Lắk', 'Dak Lak')
        .replaceAll('Bình Thuận', 'Binh Thuan');
        
    return txt;
  }
}
