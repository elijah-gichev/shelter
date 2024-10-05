import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'container.config.dart';

final I = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: true, // default
)
Future<void> configureDependencies() => I.init();
