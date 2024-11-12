import 'dart:convert';

import 'package:equatable/equatable.dart';

class ConfigEntity extends Equatable {
  final String? serverIp;
  final String? path;
  final String? imgUrl;
  final String? storeNo;
  final String? posGroup;
  final String? posId;
  final String? vat;
  final String? type;
  final int? seqNo;

  const ConfigEntity({
    this.serverIp,
    this.path,
    this.imgUrl,
    this.storeNo,
    this.posGroup,
    this.posId,
    this.vat,
    this.type,
    this.seqNo,
  });

  ConfigEntity copyWith({
    String? serverIp,
    String? path,
    String? imgUrl,
    String? storeNo,
    String? posGroup,
    String? posId,
    String? vat,
    String? type,
    int? seqNo,
  }) {
    return ConfigEntity(
      serverIp: serverIp ?? this.serverIp,
      path: path ?? this.path,
      imgUrl: imgUrl,
      storeNo: storeNo ?? this.storeNo,
      posGroup: posGroup ?? this.posGroup,
      posId: posId ?? this.posId,
      vat: vat ?? this.vat,
      type: type ?? this.type,
      seqNo: seqNo ?? this.seqNo,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ConfigEntity &&
        other.serverIp == serverIp &&
        other.path == path &&
        other.imgUrl == imgUrl &&
        other.storeNo == storeNo &&
        other.posGroup == posGroup &&
        other.posId == posId &&
        other.vat == vat &&
        other.type == type;
  }

  @override
  int get hashCode {
    return serverIp.hashCode ^
        path.hashCode ^
        imgUrl.hashCode ^
        storeNo.hashCode ^
        posGroup.hashCode ^
        posId.hashCode ^
        vat.hashCode ^
        type.hashCode;
  }

  @override
  List<Object?> get props => [
        serverIp,
        path,
        imgUrl,
        storeNo,
        posGroup,
        posId,
        vat,
        type,
      ];

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (serverIp != null) {
      result.addAll({'serverIp': serverIp});
    }
    if (path != null) {
      result.addAll({'path': path});
    }
    if (imgUrl != null) {
      result.addAll({'imgUrl': imgUrl});
    }
    if (storeNo != null) {
      result.addAll({'storeNo': storeNo});
    }
    if (posGroup != null) {
      result.addAll({'posGroup': posGroup});
    }
    if (posId != null) {
      result.addAll({'posId': posId});
    }
    if (vat != null) {
      result.addAll({'vat': vat});
    }
    if (type != null) {
      result.addAll({'type': type});
    }

    return result;
  }

  factory ConfigEntity.fromMap(Map<String, dynamic> map) {
    return ConfigEntity(
      serverIp: map['serverIp'],
      path: map['path'],
      imgUrl: map['imgUrl'],
      storeNo: map['storeNo'],
      posGroup: map['posGroup'],
      posId: map['posId'],
      vat: map['vat'],
      type: map['type'],
      seqNo: map['seqNo'],
    );
  }

  String toJson() => json.encode(toMap());

  factory ConfigEntity.fromJson(String source) =>
      ConfigEntity.fromMap(json.decode(source));
}
