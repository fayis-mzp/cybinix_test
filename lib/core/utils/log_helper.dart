import 'dart:developer' as dev;

//green
logSuccess(String msg) {
  dev.log('\x1B[32m$msg\x1B[0m');
}

// yellow
logFailed(String msg) {
  dev.log('\x1B[33m$msg\x1B[0m');
}

// red
logError(String msg) {
  dev.log('\x1B[31m$msg\x1B[0m');
}
