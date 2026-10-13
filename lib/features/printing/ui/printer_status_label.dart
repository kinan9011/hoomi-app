import 'package:flutter/painting.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../l10n/app_localizations.dart';

/// Maps a raw printer status string (the value emitted by the backend in
/// `PrinterOut.status`) to the localized status label. Centralized so list
/// rows, detail cards, and any future status surface stay in sync.
String localizedPrinterStatus(String status, AppLocalizations l10n) {
  switch (status) {
    case 'ready':
      return l10n.printingPrinterStatusReady;
    case 'connecting':
      return l10n.printingPrinterStatusConnecting;
    case 'printing':
      return l10n.printingPrinterStatusPrinting;
    case 'paused':
      return l10n.printingPrinterStatusPaused;
    case 'error':
      return l10n.printingPrinterStatusError;
    case 'disconnected':
    default:
      return l10n.printingPrinterStatusDisconnected;
  }
}

/// Status chip color shared by the printer list row and detail card.
Color printerStatusColor(String status, HoomiColors colors) {
  switch (status) {
    case 'ready':
      return colors.success;
    case 'connecting':
    case 'paused':
      return colors.warning;
    case 'printing':
      return colors.accent;
    case 'error':
      return colors.danger;
    case 'disconnected':
    default:
      return colors.inkMuted;
  }
}
