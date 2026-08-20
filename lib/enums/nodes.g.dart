// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nodes.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NodesAdapter extends TypeAdapter<Nodes> {
  @override
  final typeId = 12;

  @override
  Nodes read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Nodes.all;
      case 1:
        return Nodes.folder;
      case 2:
        return Nodes.recent;
      case 3:
        return Nodes.shared;
      case 4:
        return Nodes.security;
      case 5:
        return Nodes.tag;
      case 6:
        return Nodes.favorite;
      default:
        return Nodes.all;
    }
  }

  @override
  void write(BinaryWriter writer, Nodes obj) {
    switch (obj) {
      case Nodes.all:
        writer.writeByte(0);
      case Nodes.folder:
        writer.writeByte(1);
      case Nodes.recent:
        writer.writeByte(2);
      case Nodes.shared:
        writer.writeByte(3);
      case Nodes.security:
        writer.writeByte(4);
      case Nodes.tag:
        writer.writeByte(5);
      case Nodes.favorite:
        writer.writeByte(6);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NodesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
