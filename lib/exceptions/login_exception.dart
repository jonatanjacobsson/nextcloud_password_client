// Project imports:
import 'package:nextcloud_password_client/exceptions/general_exception.dart';

class LoginException extends GeneralException {
  LoginException(super.msg);

  @override
  String toString() {
    return msg;
  }
}
