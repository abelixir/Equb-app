import 'dart:ffi';
import 'dart:io';

import 'package:sqlite3/open.dart';

void configureSqliteForTests() {
  if (!Platform.isLinux) return;

  open.overrideFor(OperatingSystem.linux, _openLinuxSqlite);
}

DynamicLibrary _openLinuxSqlite() {
  try {
    return DynamicLibrary.open('libsqlite3.so');
  } on ArgumentError {
    return DynamicLibrary.open('libsqlite3.so.0');
  }
}
