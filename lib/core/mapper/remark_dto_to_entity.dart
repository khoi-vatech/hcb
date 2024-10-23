
import '../../entities/dto/responses/remark_dto.dart';
import '../../entities/remark_entity.dart';

class RemarkDtoToEntity {
  RemarkDtoToEntity._();

  static RemarkEntity mapFromDto(RemarkDto dto) {
    return RemarkEntity(
      name: dto.name,
    );
  }
}
