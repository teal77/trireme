/*
 * Trireme for Deluge - A Deluge thin client for Android.
 * Copyright (C) 2018  Aashrava Holla
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import 'package:trireme/common/common.dart';
import 'package:trireme/torrent_detail/files/torrent_files.dart';
import 'package:trireme/torrent_list/torrent_list_controller.dart';

const _dbFileName = "trireme.db";
const _dbVersion = 3;
const _tableName = "servers";
const _columnId = "id";
const _columnHost = "host";
const _columnPort = "port";
const _columnUsername = "username";
const _columnPassword = "password";
const _columnCertificate = "certificate";
const _columnName = "name";

class ServerDBModel {
  final int? id;
  final String host;
  final int port;
  final String username;
  final String password;
  final String certificate;

  final String name;

  ServerDBModel._(this.id, this.host, this.port, this.username, this.password,
      this.certificate, this.name);

  String get address => "$username@$host";

  bool hasSameConnection(ServerDBModel other) {
    return id == other.id &&
        host == other.host &&
        port == other.port &&
        username == other.username &&
        password == other.password &&
        certificate == other.certificate;
  }

  Map<String, Object> toMap() {
    var map = {
      _columnHost: host,
      _columnPort: port,
      _columnUsername: username,
      _columnPassword: password,
      _columnCertificate: certificate,
      _columnName: name
    };

    if (id != null) {
      map[_columnId] = id!;
    }

    return map;
  }

  factory ServerDBModel.fromMap(Map<String, Object?> map) {
    return ServerDBModel._(
        map[_columnId] as int,
        map[_columnHost] as String,
        map[_columnPort] as int,
        map[_columnUsername] as String,
        map[_columnPassword] as String,
        map[_columnCertificate] as String,
        map[_columnName] as String);
  }

  factory ServerDBModel(String host, int port, String username, String password,
      String? certificate) {
    return ServerDBModel._(
        null, host, port, username, password, certificate ?? "", "");
  }

  @override
  String toString() => name.isEmpty ? address : name;
}

class ServerDetailsDatabase {
  Database? _database;

  Future open() async {
    var appDataDir = await getApplicationDocumentsDirectory();
    var path = join(appDataDir.path, _dbFileName);
    _database = await openDatabase(path,
        version: _dbVersion,
        onCreate: _createDb,
        onUpgrade: _upgradeDb,
        singleInstance: false);
  }

  Future addServer(ServerDBModel server) async {
    await _database!.insert(_tableName, server.toMap());
  }

  Future<List<ServerDBModel>> getServers() async {
    var records = await _database!.query(_tableName);
    return records.map((map) => ServerDBModel.fromMap(map)).toList();
  }

  Future updateServer(ServerDBModel oldData, ServerDBModel newData) async {
    await _database!.update(_tableName, newData.toMap(),
        where: "$_columnId = ?", whereArgs: <Object>[oldData.id!]);
  }

  Future deleteServer(ServerDBModel server) async {
    await _database!.delete(_tableName,
        where: "$_columnId = ?", whereArgs: <Object>[server.id!]);
  }

  Future close() async {
    await _database?.close();
    _database = null;
  }
}

void _createDb(Database db, int version) async {
  await db.execute(""
      "create table $_tableName ("
      "$_columnId integer primary key autoincrement,"
      "$_columnHost text not null,"
      "$_columnPort integer not null,"
      "$_columnUsername text not null,"
      "$_columnPassword text not null,"
      "$_columnCertificate text not null,"
      "$_columnName text not null default '')");
}

void _upgradeDb(Database db, int oldVersion, int newVersion) async {
  if (oldVersion < 2) {
    await db.execute(
        "alter table $_tableName add column $_columnCertificate text not null "
        "default ''");
  }
  if (oldVersion < 3) {
    await db.execute(
        "alter table $_tableName add column $_columnName text not null "
        "default ''");
  }
}

const _sortModeKey = "sortMode";

Future saveSortMode(SortCriteria sortMode) async {
  var s = await SharedPreferences.getInstance();
  await s.setString(_sortModeKey, sortMode.toString());
}

Future<SortCriteria> getSavedSortMode() async {
  var s = await SharedPreferences.getInstance();
  var sortStr = s.get(_sortModeKey) as String?;
  return SortCriteria.values.firstWhere((s) => s.toString() == sortStr,
      orElse: () => SortCriteria.name);
}

const _reverseKey = "reverseSort";

Future saveSortReverse(bool reverse) async {
  var s = await SharedPreferences.getInstance();
  await s.setBool(_reverseKey, reverse);
}

Future<bool> getSavedSortReverseMode() async {
  var s = await SharedPreferences.getInstance();
  return s.getBool(_reverseKey) ?? false;
}

const _filterSpecKey = "filterSpec";

Future saveFilter(FilterSpec f) async {
  var s = await SharedPreferences.getInstance();
  await s.setString(_filterSpecKey, json.encode(f.toFilterDict()));
}

Future<FilterSpec> getSavedFilterSpec() async {
  var s = await SharedPreferences.getInstance();
  var filterStr = s.getString(_filterSpecKey);
  if (filterStr == null) {
    return FilterSpec.all;
  } else {
    Map<String, String> filterDict =
        (json.decode(filterStr) as Map).cast<String, String>();
    return FilterSpec(
        filterDict["state"] ?? FilterSpec.strAll,
        filterDict["label"] ?? FilterSpec.strAll,
        filterDict["tracker_host"] ?? FilterSpec.strAll);
  }
}

const _appColorKey = "appColor";

const colorList = <MaterialColor>[
  Colors.red,
  Colors.pink,
  Colors.purple,
  Colors.deepPurple,
  Colors.indigo,
  Colors.blue,
  Colors.lightBlue,
  Colors.cyan,
  Colors.teal,
  Colors.green,
  Colors.lightGreen,
  Colors.lime,
  Colors.yellow,
  Colors.orange,
  Colors.deepOrange,
  Colors.brown,
  Colors.grey,
  Colors.blueGrey
];

Future saveAppColor(MaterialColor color) async {
  if (!colorList.contains(color)) throw "Unknown material color";
  var s = await SharedPreferences.getInstance();
  await s.setInt(_appColorKey, color.shade500.toARGB32());
}

Future<MaterialColor?> getSavedAppColor() async {
  var s = await SharedPreferences.getInstance();
  var value = s.getInt(_appColorKey);
  return colorList
      .cast<MaterialColor?>()
      .firstWhere((c) => c?.shade500.toARGB32() == value, orElse: () => null);
}

//todo remove this unused pref after some time
const _appBrightnessKey = "isDark";

Future saveBrightness(bool isDark) async {
  var s = await SharedPreferences.getInstance();
  await s.setBool(_appBrightnessKey, isDark);
}

Future<Brightness> getSavedBrightness() async {
  var s = await SharedPreferences.getInstance();
  var isDark = s.getBool(_appBrightnessKey) ?? false;
  return isDark ? Brightness.dark : Brightness.light;
}

const _appThemeModeKey = "themeMode";

Future saveThemeMode(ThemeMode themeMode) async {
  var s = await SharedPreferences.getInstance();
  await s.setString(_appThemeModeKey, themeMode.name);
}

Future<ThemeMode> getSavedThemeMode() async {
  var s = await SharedPreferences.getInstance();
  var themeModeStr = s.getString(_appThemeModeKey);
  if (themeModeStr == null) {
    var brightness = await getSavedBrightness();
    if (brightness == Brightness.light) {
      return ThemeMode.light;
    } else {
      return ThemeMode.dark;
    }
  } else {
    return ThemeMode.values.byName(themeModeStr);
  }
}

const _isIecUnits = "isIec";

Future saveByteSizeStyle(ByteSizeStyle b) async {
  var s = await SharedPreferences.getInstance();
  await s.setBool(_isIecUnits, b == ByteSizeStyle.iec);
}

Future<ByteSizeStyle> getSavedByteSizeStyle() async {
  var s = await SharedPreferences.getInstance();
  var isIec = s.getBool(_isIecUnits) ?? true;
  return isIec ? ByteSizeStyle.iec : ByteSizeStyle.si;
}

const _fileSortModeKey = "fileSortMode";

Future saveFileSortMode(SortBy sortMode) async {
  var s = await SharedPreferences.getInstance();
  await s.setString(_fileSortModeKey, sortMode.toString());
}

Future<SortBy> getSavedFileSortMode() async {
  var s = await SharedPreferences.getInstance();
  var sortStr = s.get(_fileSortModeKey) as String?;
  return SortBy.values
      .firstWhere((s) => s.toString() == sortStr, orElse: () => SortBy.name);
}

const _fileSortReverseKey = "fileReverseSort";

Future saveFileSortReverse(bool reverse) async {
  var s = await SharedPreferences.getInstance();
  await s.setBool(_fileSortReverseKey, reverse);
}

Future<bool> getSavedFileSortReverseMode() async {
  var s = await SharedPreferences.getInstance();
  return s.getBool(_fileSortReverseKey) ?? false;
}

const _torrentDestinationsKey = "torrentDestinations";

Future saveTorrentDestList(List<String> dests) async {
  var s = await SharedPreferences.getInstance();
  await s.setStringList(_torrentDestinationsKey, dests);
}

Future<List<String>> getSavedTorrentDestList() async {
  var s = await SharedPreferences.getInstance();
  return (s.getStringList(_torrentDestinationsKey) ?? List.empty())
      .where((s) => s.isNotEmpty)
      .toList();
}
