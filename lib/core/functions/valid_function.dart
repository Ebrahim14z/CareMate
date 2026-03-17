import 'package:get/utils.dart';

validdata(String val, int min, int max, String type) {
  if (type == "username") {
    if (!GetUtils.isUsername(val)) {
      return "Not Username Value";
    }
  }
  if (type == "email") {
    if (!GetUtils.isEmail(val)) {
      return "Not Email Value";
    }
    if (val.length == null) {
      return "field can't be empty";
    }
  }
  if (type == "phone") {
    if (!GetUtils.isPhoneNumber(val)) {
      return "Not Phone Number Value";
    }
  }
  if (type == "password") {
    if (val.length < min) {
      return "weakpassword";
    } else if (val.length > max) {
      return "password must be less than $max";
    } else if (val.length == null) {
      return "There is No Password filed can't be empty";
    }
  }
  if (val.length == null) {
    return "field can't be empty";
  }
  if (val.length < min) {
    return "Value can't be less than $min";
  }
  if (val.length > max) {
    return "Value can't be larger than $max";
  }
}
