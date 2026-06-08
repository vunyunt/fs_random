import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import 'package:frogsoup_model/frogsoup_model.dart';
import 'random_variable_realizer.dart';

class ExponentialRandomVariableRealizer
    extends RandomVariableRealizer<ExponentialRandomVariableProto>
    with ProtoSerializable<ExponentialRandomVariableProto> {
  ExponentialRandomVariableRealizer(super.data);

  @override
  double realize() {
    return random.addExponentialNoise(
      data.offset,
      lambda: data.lambda,
      min: data.hasMin() ? data.min : 0,
      max: data.hasMax() ? data.max : double.infinity,
    );
  }

  @override
  String getDescriptionStringImpl({
    required String Function(double value) numberFormatter,
  }) {
    return '${numberFormatter(data.offset)}+';
  }

  @override
  ExponentialRandomVariableProto serialize() {
    return data;
  }

  @override
  void scaleBy(double factor, {int? roundingSignificantFigures}) {
    data.offset *= factor;
    data.lambda /= factor;
    if (data.hasMin()) {
      data.min *= factor;
    }
    if (data.hasMax()) {
      data.max *= factor;
    }

    if (roundingSignificantFigures != null) {
      data.offset = RandomVariableRealizer.roundToSignificantFigures(
        data.offset,
        roundingSignificantFigures,
      );
      data.lambda = RandomVariableRealizer.roundToSignificantFigures(
        data.lambda,
        roundingSignificantFigures,
      );
      if (data.hasMin()) {
        data.min = RandomVariableRealizer.roundToSignificantFigures(
          data.min,
          roundingSignificantFigures,
        );
      }
      if (data.hasMax()) {
        data.max = RandomVariableRealizer.roundToSignificantFigures(
          data.max,
          roundingSignificantFigures,
        );
      }
    }
  }
}
