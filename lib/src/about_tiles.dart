import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// The rows at the end of every settings screen: source code, other apps,
/// contact and licenses. English and Korean.
class AboutTiles extends StatelessWidget {
  const AboutTiles({
    super.key,
    required this.appName,
    required this.sourceUrl,
    required this.organizationUrl,
    required this.supportEmail,
  });

  /// The app name in the current language.
  final String appName;
  final String sourceUrl;
  final String organizationUrl;
  final String supportEmail;

  @override
  Widget build(BuildContext context) {
    final korean = Localizations.localeOf(context).languageCode == 'ko';
    String t(String en, String ko) => korean ? ko : en;
    return Column(
      children: [
        ListTile(
          title: Text(t('Source code', '소스 코드')),
          subtitle: Text(sourceUrl),
          onTap: () => openLink(context, Uri.parse(sourceUrl)),
        ),
        ListTile(
          title: Text(t('More open-source apps', '다른 오픈소스 앱')),
          subtitle: Text(organizationUrl),
          onTap: () => openLink(context, Uri.parse(organizationUrl)),
        ),
        ListTile(
          title: Text(t('Contact', '문의')),
          subtitle: Text(supportEmail),
          onTap: () => openLink(
            context,
            Uri(
              scheme: 'mailto',
              path: supportEmail,
              query: 'subject=${Uri.encodeComponent(appName)}',
            ),
          ),
        ),
        ListTile(
          title: Text(t('Open-source licenses', '오픈소스 라이선스')),
          onTap: () =>
              showLicensePage(context: context, applicationName: appName),
        ),
      ],
    );
  }
}

/// Opens [uri] outside the app. When nothing can open it, shows the address so
/// it can still be copied by hand.
Future<void> openLink(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on Exception {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(
      SnackBar(content: Text(uri.scheme == 'mailto' ? uri.path : '$uri')),
    );
  }
}
