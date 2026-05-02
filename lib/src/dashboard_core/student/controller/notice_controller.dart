import 'package:esc/src/dashboard_core/student/service/notice_servive.dart';
import 'package:get/get.dart';
import 'package:esc/src/dashboard_core/student/models/notice_model.dart';

class NoticeController extends GetxController {
final NoticeService _service = NoticeService();
  var noticeList = <NoticeModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotices();
  }

  void fetchNotices() {
    isLoading.value = true;

    _service.getNotices().listen((data) {
      noticeList.value = data;
      isLoading.value = false;
    });
  }
}