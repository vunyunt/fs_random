import 'dart:async';
import 'dart:math' as math;
import 'package:meta/meta.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart';
import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import '../frogsoup_random.dart';

abstract class RandomVariableRealizer<T extends GeneratedMessage> {
  late FrogsoupRandom random;
  final T data;

  RandomVariableRealizer(this.data);

  double realize();

  static FutureOr<RandomVariableRealizer> fromAny({
    required SerializableComponentRegistry registry,
    required Any data,
    required FrogsoupRandom random,
  }) async {
    final realizer = await registry.deserializeFromAny<RandomVariableRealizer>(
      data,
    );
    realizer.random = random;
    return realizer;
  }

  String _defaultNumberFormatter(double value) => value.toString();

  @protected
  String getDescriptionStringImpl({
    required String Function(double value) numberFormatter,
  });

  String getDescriptionString({
    String Function(double value)? numberFormatter,
  }) => getDescriptionStringImpl(
    numberFormatter: numberFormatter ?? _defaultNumberFormatter,
  );

  static double roundToSignificantFigures(double value, int figures) {
    if (value == 0 || !value.isFinite) return value;
    final int magnitude = (math.log(value.abs()) / math.ln10).floor();
    final double scale = math.pow(10, figures - magnitude - 1).toDouble();
    return (value * scale).round() / scale;
  }

  void scaleBy(double factor, {int? roundingSignificantFigures});

  bool get isConstantZero => false;

  T serialize();
}
