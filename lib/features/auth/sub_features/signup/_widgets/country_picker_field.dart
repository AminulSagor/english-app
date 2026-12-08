import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/features/auth/sub_features/signup/models/country_model.dart';

/// White pill showing the chosen country; opens a picker sheet on tap.
class CountryPickerField extends StatelessWidget {
  const CountryPickerField({
    required this.country,
    required this.countries,
    required this.onChanged,
    super.key,
  });

  final CountryModel country;
  final List<CountryModel> countries;
  final ValueChanged<CountryModel> onChanged;

  Future<void> _openPicker(BuildContext context) async {
    final picked = await showModalBottomSheet<CountryModel>(
      context: context,
      backgroundColor: AppPalette.surface,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card.r)),
      ),
      builder: (_) => _CountrySheet(countries: countries, selected: country),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);
    return Material(
      color: AppPalette.surface,
      borderRadius: radius,
      child: InkWell(
        onTap: () => _openPicker(context),
        borderRadius: radius,
        child: Container(
          height: 64.h,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
          child: Row(
            children: [
              CountryFlag(country: country),
              SizedBox(width: AppSpacing.md.w),
              Expanded(child: Text(country.name, style: AppTextStyles.bodyLarge)),
              const AppSvgIcon(AppIcons.chevronDown, width: 24, height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

/// Flag image when bundled, otherwise the emoji flag.
class CountryFlag extends StatelessWidget {
  const CountryFlag({required this.country, super.key});

  final CountryModel country;

  @override
  Widget build(BuildContext context) {
    final asset = country.flagAsset;
    if (asset != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(2.r),
        child: Image.asset(asset, width: 24.r, height: 16.r, fit: BoxFit.cover),
      );
    }
    return SizedBox(
      width: 24.r,
      child: Text(country.flagEmoji, style: AppTextStyles.bodyLarge, textAlign: TextAlign.center),
    );
  }
}

class _CountrySheet extends StatelessWidget {
  const _CountrySheet({required this.countries, required this.selected});

  final List<CountryModel> countries;
  final CountryModel selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final item = countries[index];
          final isSelected = item.code == selected.code;
          return ListTile(
            leading: CountryFlag(country: item),
            title: Text(item.name, style: AppTextStyles.bodyLarge),
            subtitle: Text(item.dialCode, style: AppTextStyles.bodySmall),
            trailing: isSelected
                ? const Icon(Icons.check_rounded, color: AppPalette.primaryMid)
                : null,
            onTap: () => Navigator.of(context).pop(item),
          );
        },
      ),
    );
  }
}
