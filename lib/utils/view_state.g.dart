// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_state.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ViewStateAdapter extends TypeAdapter<ViewState> {
  @override
  final int typeId = 6;

  @override
  ViewState read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ViewState()
      .._selectedFolder = fields[0] as String
      .._selectedPassword = fields[1] as String
      ..folderSplitWeights = (fields[2] as List).cast<double>()
      ..passwordSplitWeights = (fields[3] as List).cast<double>()
      ..sortedColumn = fields[4] as PlutoColumn?
      ..columnSort = fields[5] as PlutoColumnSort?;
  }

  @override
  void write(BinaryWriter writer, ViewState obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj._selectedFolder)
      ..writeByte(1)
      ..write(obj._selectedPassword)
      ..writeByte(2)
      ..write(obj.folderSplitWeights)
      ..writeByte(3)
      ..write(obj.passwordSplitWeights)
      ..writeByte(4)
      ..write(obj.sortedColumn)
      ..writeByte(5)
      ..write(obj.columnSort);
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
