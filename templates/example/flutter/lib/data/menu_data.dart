import '#/models/menu_item.dart';

// Mock records behind the data seam; providers read these until the real API exists.
const _menu = [
  MenuItem(
    id: 'm1',
    slug: 'flat-white',
    name: 'Flat white',
    description: 'Double ristretto, steamed milk.',
    price: 3.4,
    category: 'coffee',
    available: true,
  ),
  MenuItem(
    id: 'm2',
    slug: 'iced-matcha',
    name: 'Iced matcha',
    description: 'Ceremonial matcha over oat milk and ice.',
    price: 4.2,
    category: 'matcha',
    available: true,
  ),
  MenuItem(
    id: 'm3',
    slug: 'grilled-halloumi',
    name: 'Grilled halloumi',
    description: 'Flatbread, harissa yoghurt, pickled onion.',
    price: 7.5,
    category: 'grill',
    available: false,
  ),
];

List<MenuItem> getMenu([String? category]) => category == null
    ? _menu
    : _menu.where((item) => item.category == category).toList();

MenuItem? getMenuItemBySlug(String slug) =>
    _menu.where((item) => item.slug == slug).firstOrNull;
