import 'package:hive/hive.dart';
import 'package:hive_database/model.dart';

class Boxes {
  static Box<NoteModel> getdata() => Hive.box<NoteModel>('notes');
}
