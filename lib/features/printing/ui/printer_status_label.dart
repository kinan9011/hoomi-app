import '../../../../l10n/app_localizations.dart';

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
