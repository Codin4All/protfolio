import 'package:url_launcher/url_launcher.dart';

Future<void> openAndDownloadCv(String url, String fileName) async {
  await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
}
