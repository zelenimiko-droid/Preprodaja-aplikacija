import 'package:material_ui/material_ui.dart';

IconData categoryIcon(String category) {
  switch (category) {
    case 'Telefoni':
      return Icons.smartphone;
    case 'Slušalice':
      return Icons.headphones;
    case 'Patike':
      return Icons.directions_run;
    case 'Lopte':
      return Icons.sports_soccer;
    case 'Laptopovi':
      return Icons.laptop_mac;
    case 'Satovi':
      return Icons.watch;
    default:
      return Icons.devices_other;
  }
}