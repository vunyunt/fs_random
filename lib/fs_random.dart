library fs_random;

import 'package:protobuf_serializable_components/protobuf_serializable_components.dart';
import 'package:frogsoup_model/frogsoup_model.dart';

import 'src/frogsoup_random.dart';
import 'src/realizers/random_variable_realizer.dart';
import 'src/realizers/constant_random_variable_realizer.sc.dart';
import 'src/realizers/exponential_random_variable_realizer.sc.dart';
import 'src/realizers/normal_random_variable_realizer.sc.dart';
import 'src/realizers/sum_random_variable_realizer.sc.dart';
import 'src/realizers/uniform_random_variable_realizer.sc.dart';

export 'src/frogsoup_random.dart';
export 'src/realizers/random_variable_realizer.dart';
export 'src/realizers/constant_random_variable_realizer.sc.dart';
export 'src/realizers/exponential_random_variable_realizer.sc.dart';
export 'src/realizers/normal_random_variable_realizer.sc.dart';
export 'src/realizers/sum_random_variable_realizer.sc.dart';
export 'src/realizers/uniform_random_variable_realizer.sc.dart';

void registerFsRandomComponents(SerializableComponentRegistry registry) {
  registry.registerDescriptor(
    ComponentDescriptor(
      defaultInstance: ConstantRandomVariableProto.getDefault(),
      factory: (data, {registry}) => ConstantRandomVariableRealizer(data as ConstantRandomVariableProto),
    ),
  );
  registry.registerDescriptor(
    ComponentDescriptor(
      defaultInstance: ExponentialRandomVariableProto.getDefault(),
      factory: (data, {registry}) => ExponentialRandomVariableRealizer(data as ExponentialRandomVariableProto),
    ),
  );
  registry.registerDescriptor(
    ComponentDescriptor(
      defaultInstance: NormalRandomVariableProto.getDefault(),
      factory: (data, {registry}) => NormalRandomVariableRealizer(data as NormalRandomVariableProto),
    ),
  );
  registry.registerDescriptor(
    ComponentDescriptor(
      defaultInstance: SumRandomVariableProto.getDefault(),
      factory: (data, {registry}) => SumRandomVariableRealizer(data as SumRandomVariableProto),
    ),
  );
  registry.registerDescriptor(
    ComponentDescriptor(
      defaultInstance: UniformRandomVariableProto.getDefault(),
      factory: (data, {registry}) => UniformRandomVariableRealizer(data as UniformRandomVariableProto),
    ),
  );
}
