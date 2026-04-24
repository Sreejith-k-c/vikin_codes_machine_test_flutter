import 'package:get_it/get_it.dart';
import 'package:vikin_codes_machine_test_flutter/core/injection/injection_base.dart';
import 'package:vikin_codes_machine_test_flutter/services/login_service/login_impl_service.dart';
import 'package:vikin_codes_machine_test_flutter/services/login_service/login_io_service.dart';
import 'package:vikin_codes_machine_test_flutter/services/profile_service/profile_impl_service.dart';
import 'package:vikin_codes_machine_test_flutter/services/profile_service/profile_io_service.dart';

class InjectionIO implements InjectionBase {
  @override
  void initialize() {
    init(sl: locator);
  }

  Future<void> init({required GetIt sl}) async {
    sl.registerSingleton<LoginService>(LoginIoService());
    sl.registerSingleton<ProfileService>(ProfileIoService());
  }
}
