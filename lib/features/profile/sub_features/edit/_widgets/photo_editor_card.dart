import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_image.dart';

/// Square photo with a round crop guide, zoom slider and "Choose New Photo".
class PhotoEditorCard extends StatelessWidget {
  const PhotoEditorCard({
    required this.image,
    required this.zoom,
    required this.minZoom,
    required this.maxZoom,
    required this.onZoomChanged,
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onPinchStart,
    required this.onPinchUpdate,
    required this.onChoosePhoto,
    super.key,
  });

  final String? image;
  final double zoom;
  final double minZoom;
  final double maxZoom;
  final ValueChanged<double> onZoomChanged;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onPinchStart;
  final ValueChanged<double> onPinchUpdate;
  final VoidCallback onChoosePhoto;

  @override
  Widget build(BuildContext context) {
    final size = 180.r;
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Column(
        children: [
          GestureDetector(
            onScaleStart: (_) => onPinchStart(),
            onScaleUpdate: (details) => onPinchUpdate(details.scale),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg.r),
              child: SizedBox.square(
                dimension: size,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Transform.scale(
                      scale: zoom,
                      child: AppImage(image: image),
                    ),
                    Padding(
                      padding: EdgeInsets.all(AppSpacing.xs.r),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppPalette.surface, width: 2),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: AppSpacing.sm.r,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppPalette.scrim,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.open_with_rounded,
                                size: 12.r,
                                color: AppPalette.onPrimary,
                              ),
                              SizedBox(width: AppSpacing.xxs.w),
                              Text(
                                'Pinch or drag',
                                style: AppTextStyles.caption.copyWith(color: AppPalette.onPrimary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Row(
            children: [
              Text('ZOOM', style: AppTextStyles.caption.copyWith(color: AppPalette.textSecondary)),
              const Spacer(),
              Text(
                '${zoom.toStringAsFixed(1)}x',
                style: AppTextStyles.caption.copyWith(color: AppPalette.primaryMid),
              ),
            ],
          ),
          Row(
            children: [
              _ZoomButton(icon: Icons.remove_rounded, tooltip: 'Zoom out', onTap: onZoomOut),
              Expanded(
                child: Slider(
                  value: zoom,
                  min: minZoom,
                  max: maxZoom,
                  activeColor: AppPalette.primaryMid,
                  inactiveColor: AppPalette.primaryLighter,
                  onChanged: onZoomChanged,
                ),
              ),
              _ZoomButton(icon: Icons.add_rounded, tooltip: 'Zoom in', onTap: onZoomIn),
            ],
          ),
          SizedBox(height: AppSpacing.xs.h),
          Material(
            color: AppPalette.navActiveBackground,
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: InkWell(
              onTap: onChoosePhoto,
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xs.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_library_outlined, size: 16.r, color: AppPalette.primaryMid),
                    SizedBox(width: AppSpacing.xs.w),
                    Text(
                      'Choose New Photo',
                      style: AppTextStyles.labelTiny.copyWith(color: AppPalette.primaryMid),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ZoomButton extends StatelessWidget {
  const _ZoomButton({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: tooltip,
      visualDensity: VisualDensity.compact,
      style: IconButton.styleFrom(backgroundColor: AppPalette.surfaceHighest),
      icon: Icon(icon, size: 16.r, color: AppPalette.textSecondary),
    );
  }
}
