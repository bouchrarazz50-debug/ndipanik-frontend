import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../state/provider_state.dart';
import '../widgets/custom_button.dart';
import '../widgets/rive_background.dart';
import 'personal_info_screen.dart';

class ServiceTypeScreen extends StatefulWidget {
  const ServiceTypeScreen({super.key});

  @override
  State<ServiceTypeScreen> createState() => _ServiceTypeScreenState();
}

class _ServiceTypeScreenState extends State<ServiceTypeScreen> {
  final Set<String> _selected = {};

  static const _services = [
    _ServiceDef(
      id: 'tow_truck',
      title: 'Tow Truck',
      subtitle: 'Passenger car towing',
      icon: 'assets/icons/ic_svc_tow_car.png',
    ),
    _ServiceDef(
      id: 'battery_tire',
      title: 'Battery & Tire',
      subtitle: 'Jump start, battery & tire change',
      icon: 'assets/icons/ic_svc_battery.png',
    ),
    _ServiceDef(
      id: 'motorcycle',
      title: 'Motorcycle',
      subtitle: 'Motorcycles & scooters',
      icon: 'assets/icons/ic_svc_moto.png',
    ),
    _ServiceDef(
      id: 'truck_bus',
      title: 'Truck & Bus',
      subtitle: 'Heavy vehicles & trucks',
      icon: 'assets/icons/ic_svc_truck_bus.png',
    ),
  ];

  Widget _backButton() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Colors.black87,
          size: 18,
        ),
      ),
    );
  }

  Widget _buildCard(_ServiceDef svc) {
    final isSelected = _selected.contains(svc.id);
    return GestureDetector(
      onTap: () => setState(() {
        if (isSelected) {
          _selected.remove(svc.id);
        } else {
          _selected.add(svc.id);
        }
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF9EC) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryMustard
                : const Color(0xFFEEEFF1),
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primaryMustard.withValues(alpha: 0.10)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryMustard.withValues(alpha: 0.12)
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(8),
              child: Image.asset(
                svc.icon,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.directions_car_outlined,
                  color: AppColors.textGrey,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    svc.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    svc.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primaryMustard : Colors.white,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryMustard
                      : const Color(0xFFD1D5DB),
                  width: 1.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primaryMustard
                              .withValues(alpha: 0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: isSelected
                  ? const Icon(Icons.check_rounded,
                      size: 14, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: RiveBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 16),
                child: _backButton(),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      const Text(
                        'What services do',
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                      const Text(
                        'you provide?',
                        style: TextStyle(
                          color: AppColors.primaryMustard,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Select all services you offer — you can change later',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _services.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, i) =>
                              _buildCard(_services[i]),
                        ),
                      ),
                      const SizedBox(height: 14),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: _selected.isEmpty
                            ? const Center(
                                key: ValueKey('hint'),
                                child: Text(
                                  'Select at least one service to continue',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textGrey),
                                ),
                              )
                            : Center(
                                key: ValueKey('count'),
                                child: Text(
                                  '${_selected.length} service${_selected.length > 1 ? 's' : ''} selected',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryMustard,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 12),
                      CustomButton(
                        label: 'Continue',
                        onPressed: () {
                          if (_selected.isNotEmpty) {
                            ProviderState.selectedServices =
                                Set.from(_selected);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const PersonalInfoScreen(),
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceDef {
  final String id;
  final String title;
  final String subtitle;
  final String icon;

  const _ServiceDef({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
