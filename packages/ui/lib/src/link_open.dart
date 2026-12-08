// UX5 (ADR-0116): web links and maps open outside the app.
import 'package:url_launcher/url_launcher.dart' as launcher;

/// Opens [url] in the browser or the app that handles it (a map app for a
/// map link on a phone). Only http and https: anything else is refused.
Future<bool> openOutside(Uri url) async {
  if (url.scheme != 'https' && url.scheme != 'http') return false;
  try {
    return await launcher.launchUrl(url, mode: launcher.LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}
