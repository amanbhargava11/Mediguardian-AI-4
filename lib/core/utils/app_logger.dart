import 'package:flutter/foundation.dart';

class AppLogger {
  static void log(String msg)   => kDebugMode ? debugPrint('[LOG] \$msg')   : null;
  static void error(String msg) => kDebugMode ? debugPrint('[ERR] \$msg')   : null;
  static void warn(String msg)  => kDebugMode ? debugPrint('[WARN] \$msg')  : null;
  static void info(String msg)  => kDebugMode ? debugPrint('[INFO] \$msg')  : null;
}
