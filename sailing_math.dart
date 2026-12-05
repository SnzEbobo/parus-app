import 'dart:math';

class GeoPoint {
  final double lat;
  final double lon;
  GeoPoint(this.lat, this.lon);
}

class SailingMath {
  static const double earthRadius = 6371000.0; // метры

  /// Расстояние в метрах от яхты (P) до стартовой линии (A - судно ГК, B - буй)
  /// Отрицательное значение означает фальстарт (пересечение линии)
  static double distanceToStartLine(GeoPoint p, GeoPoint a, GeoPoint b) {
    // Переводим координаты в локальную декартову систему (метры) относительно точки A
    double kx = 111320.0 * cos(a.lat * pi / 180.0);
    double ky = 110540.0;

    double px = (p.lon - a.lon) * kx;
    double py = (p.lat - a.lat) * ky;
    double bx = (b.lon - a.lon) * kx;
    double by = (b.lat - a.lat) * ky;

    double lineLen = sqrt(bx * bx + by * by);
    if (lineLen == 0) return 0.0;

    // Векторное произведение дает площадь параллелограмма; делим на длину линии -> высота (дистанция)
    double crossProduct = (px * by - py * bx);
    return crossProduct / lineLen; 
  }

  /// Расчет VMG (скорость приближения к знаку или против ветра)
  static double calculateVMG(double sogKnots, double cogDeg, double targetBearingDeg) {
    double angleDiffRad = (cogDeg - targetBearingDeg) * pi / 180.0;
    return sogKnots * cos(angleDiffRad);
  }
}
