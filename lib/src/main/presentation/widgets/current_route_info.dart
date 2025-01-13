import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';

class CurrentRouteInfo extends StatelessWidget {
  const CurrentRouteInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    final sheltersState = context.read<SheltersState>();

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 16,
              left: 16,
              right: 16,
            ),
            child: Observer(
              builder: (context) {
                final fromAddress = sheltersState.fromRoutePoint?.address ?? loc.notDefined;
                final toAddress = sheltersState.toRoutePoint?.address ?? loc.notDefined;
                final countPlacemarksNearRoute = sheltersState.countPlacemarksNearRoute;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      loc.route,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      '$fromAddress->',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      toAddress,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      '${loc.findedShelters}$countPlacemarksNearRoute',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: AppColors.greyColor,
                        ),
                        onPressed: sheltersState.clearRoute,
                        child: Text(
                          loc.resetRoute,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blueColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
