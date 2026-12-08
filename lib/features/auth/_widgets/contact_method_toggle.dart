import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';

/// Email / Phone pill switch used on login, sign-up and forgot password.
class ContactMethodToggle extends StatelessWidget {
  const ContactMethodToggle({
    required this.selected,
    required this.onChanged,
    super.key,
    this.options = ContactMethod.values,
    this.padding = 4,
    this.tabVerticalPadding = 10,
  });

  final ContactMethod selected;
  final ValueChanged<ContactMethod> onChanged;

  /// Display order; sign-up shows Phone first.
  final List<ContactMethod> options;
  final double padding;
  final double tabVerticalPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding.r),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          for (final option in options)
            Expanded(
              child: _ToggleTab(
                label: option.label,
                isSelected: option == selected,
                verticalPadding: tabVerticalPadding,
                onTap: () => onChanged(option),
              ),
            ),
        ],
      ),
    );
  }
}

class _ToggleTab extends StatelessWidget {
  const _ToggleTab({
    required this.label,
    required this.isSelected,
    required this.verticalPadding,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final double verticalPadding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: verticalPadding.h),
          decoration: BoxDecoration(
            color: isSelected ? AppPalette.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.full),
            boxShadow: isSelected
                ? const [BoxShadow(color: AppPalette.shadow, offset: Offset(0, 1), blurRadius: 1)]
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.titleSmall.copyWith(
              color: isSelected ? AppPalette.primaryMid : AppPalette.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
