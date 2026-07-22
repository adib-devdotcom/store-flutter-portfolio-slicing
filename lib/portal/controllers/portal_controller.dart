import 'package:get/get.dart';
import '../../core/apps_model.dart';

class PortalController extends GetxController {
  final apps = <AppItem>[].obs;

  @override
  void onInit() {
    loadApps();
    super.onInit();
  }

  void loadApps() {
    apps.value = [
      AppItem(
        id: 'todolist',
        name: 'AI Todo List',
        description: 'Aplikasi Todo list modern dengan UI hijau kalem',
        icon: 'assets/todo_icon.png',
        route: '/todolist',
        color: '#90B582',
        status: 'active',
      ),
      AppItem(
        id: 'store',
        name: 'Furniture Shop',
        description: 'Toko furniture dengan katalog, favorit, dan profil',
        icon: 'assets/app_icon.png',
        route: '/store',
        color: '#FFB300',
        status: 'active',
      ),
      AppItem(
        id: 'app2',
        name: 'Coming Soon',
        description: 'Project slicing berikutnya',
        icon: 'construction',
        route: null,
        color: '#9E9E9E',
        status: 'coming_soon',
      ),
    ];
  }
}
