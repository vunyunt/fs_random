import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import 'package:frogsoup_model/frogsoup_model.dart';
import 'random_variable_realizer.dart';

class NormalRandomVariableRealizer
    extends RandomVariableRealizer<NormalRandomVariableProto>
    with ProtoSerializable<NormalRandomVariableProto> {
  NormalRandomVariableRealizer(super.data);

  @override
  double realize() {
    return random.addGaussianNoise(data.mean, stdDev: data.stdDev);
  }

  @override
  String getDescriptionStringImpl({
    required String Function(double value) numberFormatter,
  }) {
    return '~${numberFormatter(data.mean)} (±${numberFormatter(data.stdDev)})';
  }

  @override
  NormalRandomVariableProto serialize() {
    return data;
  }

  @override
  void scaleBy(double factor, {int? roundingSignificantFigures}) {
    data.mean *= factor;
    data.stdDev *= factor;

    if (roundingSignificantFigures != null) {
      data.mean = RandomVariableRealizer.roundToSignificantFigures(
        data.mean,
        roundingSignificantFigures,
      );
      data.stdDev = RandomVariableRealizer.roundToSignificantFigures(
        data.stdDev,
        roundingSignificantFigures,
      );
    }
  }
}
