import 'dart:math' as math;

/// Extends on the Random class to provide additional utility methods.
class FrogsoupRandom implements math.Random {
  final math.Random _random;

  FrogsoupRandom([int? seed]) : _random = math.Random(seed);

  @override
  bool nextBool() {
    return _random.nextBool();
  }

  @override
  double nextDouble() {
    return _random.nextDouble();
  }

  @override
  int nextInt(int max) {
    return _random.nextInt(max);
  }

  double nextDoubleBetween(double min, double max) {
    return min + nextDouble() * (max - min);
  }

  int stochasticRound(double value) {
    return (value + nextDouble()).floor();
  }

  double? _cachedGaussian;

  double addGaussianNoise(double value, {double stdDev = 1.0}) {
    // If a cached Gaussian value exists, use it
    if (_cachedGaussian != null) {
      final z = _cachedGaussian!;
      _cachedGaussian = null;
      return value + z * stdDev;
    }

    double u, v, s;

    do {
      u = 2.0 * nextDouble() - 1.0;
      v = 2.0 * nextDouble() - 1.0;
      s = u * u + v * v;
    } while (s >= 1.0 || s == 0.0);

    final multiplier = math.sqrt(-2.0 * math.log(s) / s);

    final z0 = u * multiplier;
    final z1 = v * multiplier;

    // Cache the second Gaussian value
    _cachedGaussian = z1;

    return value + z0 * stdDev;
  }

  double addExponentialNoise(
    double value, {
    double lambda = 1.0,
    double min = 0.0,
    double max = double.infinity,
  }) {
    final z = -math.log(1 - nextDouble()) / lambda;
    return math.min(math.max(value + z, min), max);
  }

  T? sample<T>(List<T> list) {
    if (list.isEmpty) return null;

    return list[nextInt(list.length)];
  }
}
