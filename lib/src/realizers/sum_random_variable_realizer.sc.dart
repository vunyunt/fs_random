import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import 'package:frogsoup_model/frogsoup_model.dart';
import '../frogsoup_random.dart';
import 'random_variable_realizer.dart';

class SumRandomVariableRealizer
    extends RandomVariableRealizer<SumRandomVariableProto>
    with ProtoSerializable<SumRandomVariableProto> {
  final List<RandomVariableRealizer> _subRealizers;

  SumRandomVariableRealizer(
    super.data, {
    List<RandomVariableRealizer> subRealizers = const [],
  }) : _subRealizers = subRealizers;

  @override
  set random(FrogsoupRandom value) {
    super.random = value;
    for (final r in _subRealizers) {
      r.random = value;
    }
  }

  @override
  double realize() {
    return _subRealizers.fold(0.0, (previousValue, element) {
      return previousValue + element.realize();
    });
  }

  @override
  String getDescriptionStringImpl({
    required String Function(double value) numberFormatter,
  }) {
    return _subRealizers
        .map((e) {
          return e.getDescriptionString(numberFormatter: numberFormatter);
        })
        .join(' + ');
  }

  @override
  SumRandomVariableProto serialize() {
    return data;
  }

  @override
  void scaleBy(double factor, {int? roundingSignificantFigures}) {
    for (final element in _subRealizers) {
      element.scaleBy(
        factor,
        roundingSignificantFigures: roundingSignificantFigures,
      );
    }
  }
}
