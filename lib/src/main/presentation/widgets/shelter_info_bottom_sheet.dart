import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/models/route_type.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/route_type_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ShelterInfoBottomSheet extends StatefulWidget {
  const ShelterInfoBottomSheet({
    required this.shelter,
    required this.onBack,
    required this.onBuildRoute,
    super.key,
  });

  final Shelter shelter;

  final VoidCallback onBack;

  final void Function(BuildRouteType) onBuildRoute;

  static Future<void> show(
    BuildContext context, {
    required Shelter shelter,
    required VoidCallback onBack,
    required void Function(BuildRouteType) onBuildRoute,
  }) =>
      showModalBottomSheet(
        useSafeArea: true,
        barrierColor: Colors.black.withOpacity(0.15),
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => ShelterInfoBottomSheet(
          shelter: shelter,
          onBack: onBack,
          onBuildRoute: onBuildRoute,
        ),
      );

  @override
  State<ShelterInfoBottomSheet> createState() => _ShelterInfoBottomSheetState();
}

class _ShelterInfoBottomSheetState extends State<ShelterInfoBottomSheet> {
  BuildRouteType _routeType = BuildRouteType.car;

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    final SettingsState settingsState = context.read();

    return PopScope(
      onPopInvokedWithResult: (canPop, res) async {
        widget.onBack.call();
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 16,
              left: 16,
              right: 16,
            ),
            child: Observer(
              builder: (context) {
                final isOfflineMode = settingsState.isOfflineMode;

                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (!isOfflineMode)
                        RouteTypeTabs(
                          activeRouteType: _routeType,
                          onTap: (r) {
                            setState(() {
                              _routeType = r;
                            });
                          },
                        ),
                      const SizedBox(height: 10),
                      Text(
                        widget.shelter.description,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.shelter.address,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '${loc.servesBy}${widget.shelter.supplierName}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: () {
                          final phone = widget.shelter.supplierPhone;
                          if (phone.isNotEmpty) {
                            final phoneLink = 'tel:$phone';

                            launchUrlString(
                              phoneLink,
                              mode: LaunchMode.externalApplication,
                            );
                          }
                        },
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: loc.phoneShort,
                                style: const TextStyle(
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                              TextSpan(
                                text: widget.shelter.supplierPhone,
                                style: const TextStyle(
                                  fontSize: 20,
                                  color: AppColors.blueColor,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (!isOfflineMode)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.only(bottom: 16),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: AppColors.lightBlueColor,
                            ),
                            onPressed: () => widget.onBuildRoute.call(_routeType),
                            child: Text(loc.buildRoute),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
