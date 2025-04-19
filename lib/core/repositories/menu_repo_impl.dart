import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:xml/xml.dart';
import 'package:http/http.dart' as http;
import '../../entities/combo_entity.dart';
import '../../entities/data_error.dart';
import '../../entities/dto/responses/combo_dto.dart';
import '../../entities/dto/responses/modifier_item_dto.dart';
import '../../entities/dto/responses/sub_menu_from_detail_dto.dart';
import '../../entities/dto/responses/sub_menu_from_list_dto.dart';
import '../../entities/menu_entity.dart';
import '../../entities/modifier_item_entity.dart';
import '../../entities/sub_menu_entity.dart';
import '../../entities/xml_builder_request.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../apis/soap_parameter.dart';
import '../log.dart';
import '../mapper/combo_dto_to_entity.dart';
import '../mapper/modifier_dto_to_entity.dart';
import '../mapper/sub_menu_dto_to_entity.dart';
import '../repos/local_storage_repo.dart';
import '../repos/menu_repo.dart';

class MenuRepoImpl implements MenuRepo {
  final ApiHost api;
  final LocalStorageRepo localStorageRepo;

  MenuRepoImpl({
    required this.api,
    required this.localStorageRepo,
  });

  @override
  Future<Either<DataError, List<MenuEntity>?>> getMenus() async {
    try {
      final posGroup = (await localStorageRepo.getConfig())?.posGroup ?? '';
      Map<String, String?> elements = {
        SoapParameter.posgroup: posGroup,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getMenus,
        elementsMap: elements,
      );
      
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getMenus}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getMenus),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final List<MenuEntity> menus = document
            .findAllElements('Table')
            .map((doc) => MenuEntity.fromXmlElement(doc))
            .toList();
        return right(menus);
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, List<SubMenuEntity>?>> getSubMenus({
    required String menuId,
  }) async {
    try {
      final posGroup = (await localStorageRepo.getConfig())?.posGroup ?? '';
      Map<String, String?> elements = {
        SoapParameter.selectedPOSMenu: menuId,
        SoapParameter.posgroup: posGroup,
      };

      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getSubMenus,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getSubMenus}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getSubMenus),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final List<SubMenuFromListDto> subMenusDto = document
            .findAllElements('Table')
            .map((doc) => SubMenuFromListDto.fromXmlElement(doc))
            .toList();
        return Right(
          subMenusDto
              .map((element) => SubMenuDtoToEntity.mapFromListDto(element))
              .toList(),
        );
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, SubMenuEntity?>> getSubMenuForSubMenu({
    required SubMenuEntity subMenu,
  }) async {
    try {
      final subMenuId = subMenu.id;
      Map<String, String?> elements = {
        SoapParameter.currSubItem: subMenuId,
        SoapParameter.priceLevel: '1',
        SoapParameter.qty: '1',
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
          SoapAction.getSubMenu,
          elementsMap: elements);
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getSubMenu}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getSubMenu),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        final SubMenuFromDetailDto subMenuDto =
            SubMenuFromDetailDto.fromXmlElement(
          document.findAllElements('Table1').first,
        );
        final SubMenuEntity newSubMenu =
            SubMenuDtoToEntity.mapFromDetailDtoAndEntity(
          dto: subMenuDto,
          entity: subMenu,
        );
        return right(newSubMenu);
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, ComboEntity?>> getSubMenuForCombo(
      {required ComboEntity combo}) async {
    try {
      final comboId = combo.id;
      Map<String, String?> elements = {
        SoapParameter.currSubItem: comboId,
        SoapParameter.priceLevel: '1',
        SoapParameter.qty: '1',
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
          SoapAction.getSubMenu,
          elementsMap: elements);
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getSubMenu}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getSubMenu),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        final SubMenuFromDetailDto subMenuDto =
            SubMenuFromDetailDto.fromXmlElement(
          document.findAllElements('Table1').first,
        );
        final ComboEntity newCombo =
            ComboDtoToEntity.mapFromDetailDtoAndComboEntity(
          dto: subMenuDto,
          entity: combo,
        );
        return right(newCombo);
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, ModifierItemEntity?>> getSubMenuForModifier(
      {required ModifierItemEntity modifier}) async {
    try {
      final modifierId = modifier.id;
      Map<String, String?> elements = {
        SoapParameter.currSubItem: modifierId,
        SoapParameter.priceLevel: '1',
        SoapParameter.qty: '1',
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
          SoapAction.getSubMenu,
          elementsMap: elements);
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getSubMenu}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getSubMenu),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        final SubMenuFromDetailDto subMenuDto =
            SubMenuFromDetailDto.fromXmlElement(
          document.findAllElements('Table1').first,
        );
        final ModifierItemEntity newModifier =
            ModifierDtoToEntity.mapFromDetailDtoAndComboEntity(
          dto: subMenuDto,
          entity: modifier,
        );
        return right(newModifier);
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, List<ComboEntity>?>> getCombo(
      {required SubMenuEntity subMenu}) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.currSubItem: subMenu.id,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getCombos,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getCombos}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getCombos),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        final List<ComboDto> comboDto = document
            .findAllElements('Table')
            .map((doc) => ComboDto.fromXmlElement(doc))
            .toList();

        return right(
            comboDto.map((dto) => ComboDtoToEntity.mapFromDto(dto)).toList());
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, List<ModifierItemEntity>?>> getModifiers({
    required ComboEntity combo,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.modifierItem: combo.modifierId,
      };

      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getModifiers,
        elementsMap: elements,
      );
      logger.d(body);
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getModifiers}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getModifiers),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        final List<ModifierItemDto> modifierItemsDto = document
            .findAllElements('Table')
            .map((doc) => ModifierItemDto.fromXmlElement(doc))
            .toList();

        return right(modifierItemsDto
            .map((dto) => ModifierDtoToEntity.mapFromDto(dto))
            .toList());
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }

  @override
  Future<Either<DataError, List<SubMenuEntity>?>> searchSubMenu({
    required String value,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.key: value,
      };

      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.searchSubMenu,
        elementsMap: elements,
      );
      logger.d(body);
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.searchSubMenu}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.searchSubMenu),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        final List<SubMenuFromDetailDto> subMenuFromDetailDtos = document
            .findAllElements('Table')
            .map((doc) => SubMenuFromDetailDto.fromXmlElement(doc))
            .toList();

        return right(subMenuFromDetailDtos
            .map(
                (dto) => SubMenuDtoToEntity.mapFromSearchDtoAndEntity(dto: dto))
            .toList());
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }
}
