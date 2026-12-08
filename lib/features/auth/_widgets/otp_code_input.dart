import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Row of OTP boxes backed by one hidden text field.
class OtpCodeInput extends StatefulWidget {
  const OtpCodeInput({
    required this.onChanged,
    super.key,
    this.length = AppConstants.otpLength,
    this.onCompleted,
    this.boxColor = AppPalette.surfaceDim,
    this.radius = AppRadius.card,
    this.placeholder = '—',
    this.placeholderColor = AppPalette.surfaceDim,
    this.spaceEvenly = true,
  });

  final int length;
  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onCompleted;
  final Color boxColor;
  final double radius;

  /// Shown in empty boxes, e.g. "—" or "•".
  final String placeholder;
  final Color placeholderColor;

  /// Spread boxes across the width instead of a fixed gap.
  final bool spaceEvenly;

  @override
  State<OtpCodeInput> createState() => _OtpCodeInputState();
}

class _OtpCodeInputState extends State<OtpCodeInput> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_refresh);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_refresh)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _handleChanged(String value) {
    setState(() {});
    widget.onChanged(value);
    if (value.length == widget.length) {
      widget.onCompleted?.call(value);
      _focusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;
    final activeIndex = _focusNode.hasFocus ? code.length.clamp(0, widget.length - 1) : -1;

    return GestureDetector(
      onTap: _focusNode.requestFocus,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: widget.spaceEvenly
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.length; i++)
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: widget.spaceEvenly ? 0 : 5.w),
                    child: _OtpBox(
                      digit: i < code.length ? code[i] : null,
                      isActive: i == activeIndex,
                      placeholder: widget.placeholder,
                      placeholderColor: widget.placeholderColor,
                      color: widget.boxColor,
                      radius: widget.radius,
                    ),
                  ),
                ),
            ],
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                maxLength: widget.length,
                showCursor: false,
                enableInteractiveSelection: false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(counterText: '', filled: false),
                onChanged: _handleChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  const _OtpBox({
    required this.digit,
    required this.isActive,
    required this.placeholder,
    required this.placeholderColor,
    required this.color,
    required this.radius,
  });

  final String? digit;
  final bool isActive;
  final String placeholder;
  final Color placeholderColor;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final hasDigit = digit != null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 64.w,
      height: 80.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: hasDigit ? AppPalette.surface : color,
        borderRadius: BorderRadius.circular(radius.r),
        border: Border.all(
          color: isActive || hasDigit ? AppPalette.primaryMid : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Text(
        digit ?? placeholder,
        style: AppTextStyles.headlineLarge.copyWith(
          color: hasDigit ? AppPalette.textPrimary : placeholderColor,
          fontWeight: hasDigit ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
    );
  }
}
