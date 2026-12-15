import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../shared/constants.dart';

class SidePanel extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final titleStyle = TextStyle(
      color: Theme.of(context).colorScheme.secondary,
    );
    final subtitleStyle = TextStyle(
      color: Theme.of(context).colorScheme.tertiary.withAlpha(130),
    );
    return Drawer(
      child: ListView(
        padding: .zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.0,
              children: [
                // app name
                Text(
                  appName,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                // app version
                Text(
                  appVersion,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'free and open souce',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
          // source repository
          ListTile(
            visualDensity: VisualDensity.compact,
            title: Text('Source Repository', style: titleStyle),
            subtitle: Text(
              sourceRepository.replaceFirst('https://', ''),
              style: subtitleStyle,
            ),
            onTap: () => launchUrl(Uri.parse(sourceRepository)),
          ),
          // privacy policy
          ListTile(
            visualDensity: VisualDensity.compact,
            title: Text('Privacy Policy', style: titleStyle),
            subtitle: Text(
              privacyPolicy.replaceFirst('https://', ''),
              style: subtitleStyle,
            ),
            onTap: () => launchUrl(Uri.parse(privacyPolicy)),
          ),
          // privacy policy
          ListTile(
            visualDensity: VisualDensity.compact,
            title: Text('Play Store', style: titleStyle),
            subtitle: Text(appId, style: subtitleStyle),
            onTap: () => launchUrl(Uri.parse(playStore)),
          ),
          // developer website
          ListTile(
            visualDensity: VisualDensity.compact,
            title: Text('Developer Website', style: titleStyle),
            subtitle: Text(
              developerWebsite.replaceFirst('https://', ''),
              style: subtitleStyle,
            ),
            onTap: () => launchUrl(Uri.parse(developerWebsite)),
          ),
          // attributions
          ListTile(
            visualDensity: VisualDensity.compact,
            title: Text('Podcast Index', style: titleStyle),
            subtitle: Text(
              pcIdxSite.replaceFirst('https://', ''),
              style: subtitleStyle,
            ),
            onTap: () => launchUrl(Uri.parse(pcIdxSite)),
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            title: Text('FlatIcon', style: titleStyle),
            subtitle: Text(
              flatIconSite.replaceFirst('https://', ''),
              style: subtitleStyle,
            ),
            onTap: () => launchUrl(Uri.parse(flatIconSite)),
          ),
        ],
      ),
    );
  }
}
