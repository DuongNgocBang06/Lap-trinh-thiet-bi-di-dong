import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class ContainerDimensionController extends ChangeNotifier {
  static const double minRadius = 10.0;
  static const double maxRadius = 200.0;

  double _radius = 50.0;
  String? _errorMessage;

  double get radius => _radius;
  String? get errorMessage => _errorMessage;

  /// Bộ lọc ký tự chỉ cho phép chữ số 0-9
  static final List<TextInputFormatter> digitOnlyFormatters = [
    FilteringTextInputFormatter.digitsOnly,
  ];

  bool updateRadius(String rawInput) {
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      _errorMessage = 'Vui lòng nhập bán kính (từ 10 đến 200 px).';
      notifyListeners();
      return false;
    }

    final parsed = double.tryParse(trimmed);
    if (parsed == null) {
      _errorMessage = 'Giá trị không hợp lệ. Chỉ nhập số từ 0 đến 9.';
      notifyListeners();
      return false;
    }

    if (parsed < minRadius || parsed > maxRadius) {
      _errorMessage = 'Bán kính phải nằm trong khoảng từ 10 đến 200 pixel.';
      notifyListeners();
      return false;
    }

    _radius = parsed;
    _errorMessage = null;
    notifyListeners();
    return true;
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }
}