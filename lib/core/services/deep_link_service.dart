import 'package:app_links/app_links.dart';
import 'package:get/get.dart';

class DeepLinkService {
  static final AppLinks _appLinks = AppLinks();

  static void init() {
    _appLinks.uriLinkStream.listen((uri) {
      if (uri != null) {
        print("🔥 DeepLink: $uri");

        /// لو ده verification
        if (uri.host == "login-callback") {
          Get.offAllNamed("/homepage");
        }
      }
    });
  }
}
