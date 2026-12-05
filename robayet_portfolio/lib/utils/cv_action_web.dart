import 'dart:html' as html;

Future<void> openAndDownloadCv(String url, String fileName) async {
  final resolvedUrl = Uri.base.resolve(url).toString();

  // Open the PDF for viewing, then use a same-origin download link.
  html.window.open(resolvedUrl, '_blank');
  final downloadLink = html.AnchorElement(href: resolvedUrl)
    ..download = fileName
    ..style.display = 'none';
  html.document.body?.append(downloadLink);
  downloadLink.click();
  downloadLink.remove();
}
