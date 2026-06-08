import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import 'package:frogsoup_model/frogsoup_model.dart';
import 'random_variable_realizer.dart';

class UniformRandomVariableRealizer
    extends RandomVariableRealizer<UniformRandomVariableProto>
    with ProtoSerializable<UniformRandomVariableProto> {
  UniformRandomVariableRealizer(super.data);

  @override
  double realize() {
    return random.nextDoubleBetween(data.min, data.max);
  }

  @override
  String getDescriptionStringImpl({
    required String Function(double value) numberFormatter,
  }) {
    return '${numberFormatter(data.min)} ~ ${numberFormatter(data.max)}';
  }

  @override
  UniformRandomVariableProto serialize() {
    return data;
  }

  @override
  void scaleBy(double factor, {int? roundingSignificantFigures}) {
    data.min *= factor;
    data.max *= factor;

    if (roundingSignificantFigures != null) {
      data.min = RandomVariableRealizer.roundToSignificantFigures(
        data.min,
        roundingSignificantFigures,
      );
      data.max = RandomVariableRealizer.roundToSignificantFigures(
        data.max,
        roundingSignificantFigures,
      );
    }
  }
}
