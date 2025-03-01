import '../section_entity.dart';
import '../table_entity.dart';

class OrderArgumentEntity {
  final TableEntity? selectedTable;
  final SectionEntity? selectedSection;
  OrderArgumentEntity({this.selectedTable, this.selectedSection});
}
