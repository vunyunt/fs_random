import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import 'package:frogsoup_model/frogsoup_model.dart';
import 'random_variable_realizer.dart';

class ConstantRandomVariableRealizer
    extends RandomVariableRealizer<ConstantRandomVariableProto>
    with ProtoSerializable<ConstantRandomVariableProto> {
  ConstantRandomVariableRealizer(super.data);

  @override
  double realize() {
    return data.value;
  }

  @override
  String getDescriptionStringImpl({required numberFormatter}) {
    return numberFormatter(data.value);
  }

  @override
  ConstantRandomVariableProto serialize() {
    return data;
  }

  @override
  void scaleBy(double factor, {int? roundingSignificantFigures}) {
    data.value *= factor;
    if (roundingSignificantFigures != null) {
      data.value = RandomVariableRealizer.roundToSignificantFigures(
        data.value,
        roundingSignificantFigures,
      );
    }
  }

  @override
  bool get isConstantZero => data.value == 0;
}
