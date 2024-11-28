import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/models/route_type.dart';
import 'package:belgorod_shelter/src/main/domain/states/fill_address_state.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/address_form_field.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/route_type_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'package:provider/provider.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

class BuildRouteBottomSheet extends StatefulWidget {
  const BuildRouteBottomSheet({
    required this.onFinishBuildRoute,
    required this.onStartBuildRoute,
    super.key,
  });

  static Future<void> show(
    BuildContext context, {
    required void Function(Point) onFinishBuildRoute,
    required void Function(Point) onStartBuildRoute,
  }) =>
      showModalBottomSheet(
        useSafeArea: true,
        barrierColor: Colors.black.withOpacity(0.15),
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        context: context,
        builder: (context) => BuildRouteBottomSheet(
          onFinishBuildRoute: onFinishBuildRoute,
          onStartBuildRoute: onStartBuildRoute,
        ),
      );

  final void Function(Point) onStartBuildRoute;

  final void Function(Point) onFinishBuildRoute;

  @override
  State<BuildRouteBottomSheet> createState() => _BuildRouteBottomSheetState();
}

class _BuildRouteBottomSheetState extends State<BuildRouteBottomSheet> {
  late final SearchController fromAddressController;

  late final SearchController toAddressController;

  late final SheltersState sheltersState = context.read();

  late final FillAddressState fillAddressState = context.read();

  BuildRouteType _routeType = BuildRouteType.car;

  @override
  void initState() {
    fromAddressController = SearchController();
    toAddressController = SearchController();

    fromAddressController.text = fillAddressState.fromAddressString ?? '';
    toAddressController.text = fillAddressState.toAddressString ?? '';

    fromAddressController.addListener(() {
      final text = fromAddressController.text;
      fillAddressState.suggestFromAddress(text);
    });

    toAddressController.addListener(() {
      final text = toAddressController.text;
      fillAddressState.suggestToAddress(text);
    });

    super.initState();
  }

  Future<void> _onBuildRoute() async {
    final fromAddressPoint = fillAddressState.fromAddressPoint;
    final toAddressPoint = fillAddressState.toAddressPoint;

    final fromAddressString = fillAddressState.fromAddressString;
    final toAddressString = fillAddressState.toAddressString;

    if (fromAddressPoint == null || toAddressPoint == null) {
      return;
    }

    widget.onStartBuildRoute.call(fromAddressPoint);

    await sheltersState.buildRoute(
      fromPoint: fromAddressPoint,
      toPoint: toAddressPoint,
      fromAddress: fromAddressString,
      toAddress: toAddressString,
      routeType: _routeType,
    );

    if (mounted) {
      widget.onFinishBuildRoute.call(fromAddressPoint);
      await context.router.maybePop();
    }
  }

  Future<void> _clear() async {
    await fillAddressState.clear();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return ReactionBuilder(
      builder: (context) => reaction(
        (_) => fillAddressState.fromAddressString,
        (fromAddressString) {
          if (fromAddressString != null) {
            fromAddressController.text = fromAddressString;
          }
        },
      ),
      child: PopScope(
        onPopInvokedWithResult: (canPop, res) async {
          await _clear();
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
              padding: EdgeInsets.only(
                top: 16,
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Observer(
                builder: (context) {
                  final isLoading = sheltersState.visibleLoadStatus.isLoading;
                  final readyToBuildRoute = fillAddressState.readyToBuildRoute;

                  final suggestsFrom = fillAddressState.fromAddressSuggests;
                  final suggestsTo = fillAddressState.toAddressSuggests;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RouteTypeTabs(
                        activeRouteType: _routeType,
                        onTap: (r) {
                          setState(() {
                            _routeType = r;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      AddressFormField(
                        searchController: fromAddressController,
                        hintText: loc.from,
                        suggests: suggestsFrom,
                        onSelectItem: (suggest) {
                          fromAddressController.closeView(suggest.displayText);
                          fillAddressState.setFromAddress(suggest);
                        },
                        onReset: () {
                          fromAddressController.clear();
                          fillAddressState.clearFromAddress();
                        },
                      ),
                      const SizedBox(height: 10),
                      AddressFormField(
                        searchController: toAddressController,
                        hintText: loc.to,
                        suggests: suggestsTo,
                        onSelectItem: (suggest) {
                          toAddressController.closeView(suggest.displayText);
                          fillAddressState.setToAddress(suggest);
                        },
                        onReset: () {
                          toAddressController.clear();
                          fillAddressState.clearToAddress();
                        },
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
                          onPressed: isLoading || !readyToBuildRoute ? null : _onBuildRoute,
                          child: Text(loc.buildRoute),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
