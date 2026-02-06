import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: true,
)
Future<GetIt> configureDependencies() async {
  await $initGetIt(locator);
}
