import 'language.dart';

class ViLanguage {
  Map<String, String> generateLanguage() {
    return {
      LanguageKey.login: 'Đăng nhập',
      LanguageKey.exit: 'Thoát',
      LanguageKey.available: 'Còn trống',
      LanguageKey.reserved: 'Đã đặt',
      LanguageKey.temporaryCalculated: 'Tạm tính',
      LanguageKey.unknown: 'Không xác định',
      LanguageKey.configuration: 'Cấu hình',
      LanguageKey.changeLanguage: 'Thay đổi ngôn ngữ',
      LanguageKey.testConnection: 'Kiểm tra kết nối',
      LanguageKey.save: 'Lưu',
      LanguageKey.close: 'Đóng',
      LanguageKey.select: 'Chọn',
      LanguageKey.cancel: 'Huỷ',
      LanguageKey.yes: 'Có',
      LanguageKey.no: 'Không',
      LanguageKey.password: 'Mật khẩu',
      LanguageKey.table: 'Bàn',
      LanguageKey.section: 'Tầng',
      LanguageKey.quantity: 'Số lượng',
      LanguageKey.maxTotalQuantity: 'Số lượng tối đa:',
      LanguageKey.maxTotalQuantityExceeded:
          'Vui lòng chọn trong số lượng cho phép',
      LanguageKey.equalTotalQuantity:
          'Vui lòng chọn số lượng phải bằng với @quantity',
      LanguageKey.messageNewOrderNotSave: 'Đơn chưa gửi, bạn có muốn thoát?',
      LanguageKey.titleResendOrder: 'Gửi lại đơn hàng',
      LanguageKey.messageResendOrder: 'Bạn có muốn gửi lại đơn hàng?',
      LanguageKey.persons: 'Số Khách',
      LanguageKey.total: 'Tổng tiền',
      LanguageKey.remark: 'Ghi chú',
      LanguageKey.send: 'Gửi',
      LanguageKey.resend: 'Gửi lại',
      LanguageKey.delete: 'Xoá',
      LanguageKey.remove: 'Bớt',
      LanguageKey.add: 'Thêm',
      LanguageKey.confirm: 'Xác nhận',
      LanguageKey.name: 'Tên',
      LanguageKey.price: 'Giá',
      LanguageKey.disc: 'Giảm giá',
      LanguageKey.type: 'Loại',
      LanguageKey.itemCode: 'Mã món',
      LanguageKey.instruction: 'Hướng dẫn',
      LanguageKey.modifier: 'Món thêm',
      LanguageKey.masterCode: 'Mã chính',
      LanguageKey.combo: 'Combo',
      LanguageKey.hidden: 'Ẩn',
      LanguageKey.segNo: 'STT',
      LanguageKey.tax: 'Thuế',
      LanguageKey.taxAmount: 'Tiền thuế',
      LanguageKey.selectOrder: 'Chọn đơn',
      LanguageKey.selectGroupedTable: 'Chọn bàn nhóm',
      LanguageKey.moveTable: 'Chuyển bàn',
      LanguageKey.sampleRemark: 'Ghi chú mẫu',
      LanguageKey.passwordIncorrect: 'Mật khẩu không đúng',
      LanguageKey.passwordConfirm: 'Xác nhận mật khẩu',

      // Error
      LanguageKey.error: 'Lỗi',
      LanguageKey.warning: 'Cảnh báo',

      // Message
      LanguageKey.messageTestConnectionFail: 'Kiểm tra kết nối thất bại',
      LanguageKey.messageTestConnectionSussess: 'Kiểm tra kết nối thành công',
      LanguageKey.messageCantCheckValidDate: 'Không thể kiểm tra ngày hợp lệ',
      LanguageKey.messageCheckValidDateFail:
          'Vui lòng kết thúc ngày trước khi đăng nhập',
      LanguageKey.messageLoginFail:
          'Tên đăng nhập hoặc mật khẩu không chính xác',
      LanguageKey.messageTableOpenByParams: 'Bàn được mở bởi @openBy',
      LanguageKey.messageCantGetSections: 'Không thể tải các tầng',
      LanguageKey.messageCantGetTables: 'Không thể tải các bàn',
      LanguageKey.messageCantGetMenus: 'Không thể tải các menu',
      LanguageKey.messageCantGetSubMenus: 'Không thể tải các menu con',
      LanguageKey.messageCantGetSubMenuDetail:
          'Không thể tải chi tiết menu con',
      LanguageKey.messageCantGetCombos: 'Không thể tải các combo',
      LanguageKey.messageCantGetModifiers: 'Không thể tải các món thêm',
      LanguageKey.messageCantGetOrders: 'Không thể tải các đơn hàng',
      LanguageKey.messageCantSendOrders: 'Không thể gửi các đơn hàng',
      LanguageKey.messageCantGetNewOrderId: 'Không thể tải ID đơn hàng mới',
      LanguageKey.messageCantMoveTable: 'Bàn muốn chuyển không trống',
    };
  }
}
