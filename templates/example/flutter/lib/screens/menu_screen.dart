import '{{material}}';

import '#/content/menu_content.dart';
import '#/widgets/menu/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(menuContent.title)),
      body: const SafeArea(child: MenuList()),
    );
  }
}
