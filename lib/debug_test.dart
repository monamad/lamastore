import 'package:lamastore/features/main_layout/logic/main_layout_controller.dart';

void testController() {
  final controller = MainLayoutController();

  print('Initial selected index: ${controller.selectedIndex}');

  // Test switching tabs
  for (int i = 0; i < 4; i++) {
    controller.onItemTapped(i);
    print('After tapping tab $i, selected index: ${controller.selectedIndex}');
  }
}
