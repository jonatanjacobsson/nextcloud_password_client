// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_state.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ViewStateAdapter extends TypeAdapter<ViewState> {
  @override
  final int typeId = 5;

  @override
  ViewState read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ViewState()
      .._selectedFolder = fields[0] as String
      .._selectedPassword = fields[1] as String
      ..folderSplitPosition = fields[3] as double
      ..passwordSplitPosition = fields[4] as double;
  }

  @override
  void write(BinaryWriter writer, ViewState obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj._selectedFolder)
      ..writeByte(1)
      ..write(obj._selectedPassword)
      ..writeByte(3)
      ..write(obj.folderSplitPosition)
      ..writeByte(4)
      ..write(obj.passwordSplitPosition);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ViewStateAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
