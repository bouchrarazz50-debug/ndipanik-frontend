class ProviderState {
  static Set<String> selectedServices = {};

  static const Map<String, String> serviceLabels = {
    'tow_truck': 'Tow Truck',
    'battery_tire': 'Battery & Tire',
    'motorcycle': 'Motorcycle',
    'truck_bus': 'Truck & Bus',
  };

  static const Map<String, String> serviceIcons = {
    'tow_truck': 'assets/icons/ic_svc_tow_car.png',
    'battery_tire': 'assets/icons/ic_svc_battery.png',
    'motorcycle': 'assets/icons/ic_svc_moto.png',
    'truck_bus': 'assets/icons/ic_svc_truck_bus.png',
  };

  static String iconFor(String serviceType) {
    switch (serviceType) {
      case 'Tow Truck':
        return serviceIcons['tow_truck']!;
      case 'Battery & Tire':
        return serviceIcons['battery_tire']!;
      case 'Motorcycle':
        return serviceIcons['motorcycle']!;
      case 'Truck & Bus':
        return serviceIcons['truck_bus']!;
      default:
        return serviceIcons['tow_truck']!;
    }
  }

  static String idFor(String serviceType) {
    switch (serviceType) {
      case 'Tow Truck':
        return 'tow_truck';
      case 'Battery & Tire':
        return 'battery_tire';
      case 'Motorcycle':
        return 'motorcycle';
      case 'Truck & Bus':
        return 'truck_bus';
      default:
        return '';
    }
  }
}
