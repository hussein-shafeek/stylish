import 'package:stylish/config/local/cache_helper_secure.dart';
import 'package:stylish/config/routes/app_routes.dart';
import 'package:stylish/config/routes/routes.dart';

Future<void> logout() async {
  await CacheHelperSecure.removeAllData();
  router.go(Routes.loginView);
}
