import 'package:flutter/material.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/features/report/models/report_category.dart';

/// Icon and colour for each [ReportCategory].
extension ReportCategoryStyle on ReportCategory {
  IconData get icon => switch (this) {
    ReportCategory.spam => Icons.report_gmailerrorred_rounded,
    ReportCategory.harassment => Icons.gavel_rounded,
    ReportCategory.hateSpeech => Icons.campaign_rounded,
    ReportCategory.inappropriate => Icons.visibility_off_rounded,
    ReportCategory.other => Icons.more_horiz_rounded,
  };

  Color get color => switch (this) {
    ReportCategory.spam => AppPalette.primaryMid,
    ReportCategory.harassment => AppPalette.rose,
    ReportCategory.hateSpeech => AppPalette.coral,
    ReportCategory.inappropriate => AppPalette.violet,
    ReportCategory.other => AppPalette.textSecondary,
  };
}
