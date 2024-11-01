import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/address_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';

class BuildRouteBottomSheet extends StatefulWidget {
  const BuildRouteBottomSheet({
    super.key,
  });

  static Future<void> show(
    BuildContext context,
  ) =>
      showModalBottomSheet(
        useSafeArea: true,
        barrierColor: Colors.black.withOpacity(0.15),
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        context: context,
        builder: (context) => const BuildRouteBottomSheet(),
      );

  @override
  State<BuildRouteBottomSheet> createState() => _BuildRouteBottomSheetState();
}

class _BuildRouteBottomSheetState extends State<BuildRouteBottomSheet> {
  late final TextEditingController fromAddressController;

  late final TextEditingController toAddressController;

  late final SheltersState sheltersState = context.read();

  @override
  void initState() {
    fromAddressController = TextEditingController();
    toAddressController = TextEditingController();
    super.initState();
  }

  Future<void> _onBuildRoute() async {
    final fromAddress = fromAddressController.text;
    final toAddress = toAddressController.text;

    await sheltersState.buildSearchRoute(
      fromAddress: fromAddress,
      toAddress: toAddress,
    );

    if (mounted) {
      await context.router.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: 16,
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Observer(
            builder: (context) {
              final isLoading = sheltersState.visibleLoadStatus.isLoading;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AddressFormField(
                    textController: fromAddressController,
                    hintText: loc.from,
                    onSuffixTap: () {},
                  ),
                  const SizedBox(height: 10),
                  AddressFormField(
                    textController: toAddressController,
                    hintText: loc.to,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 16),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: AppColors.lightBlueColor,
                      ),
                      onPressed: isLoading ? null : _onBuildRoute,
                      child: Text(loc.buildRoute),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
