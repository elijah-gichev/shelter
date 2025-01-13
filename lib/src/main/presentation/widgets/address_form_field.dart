import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

class AddressFormField extends StatefulWidget {
  const AddressFormField({
    required this.searchController,
    required this.hintText,
    required this.suggests,
    required this.onSelectItem,
    this.onReset,
    super.key,
  });

  final SearchController searchController;

  final String hintText;

  final VoidCallback? onReset;

  final void Function(SuggestItem) onSelectItem;

  final List<SuggestItem> suggests;

  @override
  State<AddressFormField> createState() => _AddressFormFieldState();
}

class _AddressFormFieldState extends State<AddressFormField> {
  Widget _buildSuffixIcon() {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: widget.onReset,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.lightBlueColor,
        ),
        padding: const EdgeInsets.all(5),
        child: const Icon(
          Icons.close,
          color: AppColors.whiteColor,
          size: 15,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      searchController: widget.searchController,
      isFullScreen: false,
      viewConstraints: const BoxConstraints(
        minWidth: 500,
        minHeight: 650,
      ),
      builder: (context, controller) {
        return SearchBar(
          controller: controller,
          padding: const WidgetStatePropertyAll(
            EdgeInsets.only(
              left: 10,
              right: 10,
            ),
          ),
          side: WidgetStateProperty.all(BorderSide.none),
          backgroundColor: WidgetStateProperty.all(AppColors.greyColor),
          elevation: WidgetStateProperty.all(0),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onTap: () {
            controller.openView();
          },
          hintText: widget.hintText,
          hintStyle: WidgetStateProperty.all(
            TextStyle(
              color: AppColors.inactiveColor,
              fontSize: 20.sp,
            ),
          ),
          trailing: [if (widget.searchController.text.isNotEmpty) _buildSuffixIcon()],
          textStyle: WidgetStateProperty.all(
            TextStyle(
              color: AppColors.lightBlueColor,
              fontSize: 20.sp,
              decoration: TextDecoration.none,
            ),
          ),
        );
      },
      viewElevation: 0,
      viewBuilder: (suggestions) {
        return MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: ListView(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            children: suggestions.toList(),
          ),
        );
      },
      dividerColor: AppColors.greenColor,
      suggestionsBuilder: (context, controller) {
        return widget.suggests.map(
          (s) => ListTile(
            title: Text(s.displayText),
            onTap: () => widget.onSelectItem(s),
          ),
        );
      },
    );
  }
}
