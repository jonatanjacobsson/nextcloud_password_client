// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PasswordModelAdapter extends TypeAdapter<PasswordModel> {
  @override
  final int typeId = 4;

  @override
  PasswordModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PasswordModel()
      ..id = fields[0] as String
      ..label = fields[1] as String
      ..username = fields[2] as String
      ..password = fields[3] as String
      ..url = fields[4] as String
      ..notes = fields[5] as String
      ..customFields = fields[6] as String
      ..status = fields[7] as int
      ..statusCode = fields[8] as String
      ..hash = fields[9] as String
      ..folder = fields[10] as String
      ..revision = fields[11] as String
      ..share = fields[12] as String
      ..shared = fields[13] as bool
      ..cseType = fields[14] as String
      ..cseKey = fields[15] as String
      ..sseType = fields[16] as String
      ..client = fields[17] as String
      ..hidden = fields[18] as bool
      ..trashed = fields[19] as bool
      ..favorite = fields[20] as bool
      ..editable = fields[21] as bool
      ..edited = fields[22] as int
      ..created = fields[23] as int
      ..updated = fields[24] as int
      ..revisions = (fields[25] as List).cast<PasswordRevisionModel>()
      ..tags = (fields[26] as List).cast<String>()
      ..shares = (fields[27] as List).cast<PasswordShareModel>();
  }

  @override
  void write(BinaryWriter writer, PasswordModel obj) {
    writer
      ..writeByte(28)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.label)
      ..writeByte(2)
      ..write(obj.username)
      ..writeByte(3)
      ..write(obj.password)
      ..writeByte(4)
      ..write(obj.url)
      ..writeByte(5)
      ..write(obj.notes)
      ..writeByte(6)
      ..write(obj.customFields)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.statusCode)
      ..writeByte(9)
      ..write(obj.hash)
      ..writeByte(10)
      ..write(obj.folder)
      ..writeByte(11)
      ..write(obj.revision)
      ..writeByte(12)
      ..write(obj.share)
      ..writeByte(13)
      ..write(obj.shared)
      ..writeByte(14)
      ..write(obj.cseType)
      ..writeByte(15)
      ..write(obj.cseKey)
      ..writeByte(16)
      ..write(obj.sseType)
      ..writeByte(17)
      ..write(obj.client)
      ..writeByte(18)
      ..write(obj.hidden)
      ..writeByte(19)
      ..write(obj.trashed)
      ..writeByte(20)
      ..write(obj.favorite)
      ..writeByte(21)
      ..write(obj.editable)
      ..writeByte(22)
      ..write(obj.edited)
      ..writeByte(23)
      ..write(obj.created)
      ..writeByte(24)
      ..write(obj.updated)
      ..writeByte(25)
      ..write(obj.revisions)
      ..writeByte(26)
      ..write(obj.tags)
      ..writeByte(27)
      ..write(obj.shares);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PasswordModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
