import 'package:database/SqLite/local_database/Screens/splashScreen.dart';
import 'package:database/SqLite/local_database/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {

  @override
  Widget build(BuildContext context) {
    debugPrint('build function');
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Settings')),
      body: Consumer<Themeprovider>(
        builder: (ctx, provider, _) {
          debugPrint('consumer function');
          return SwitchListTile.adaptive(
            value: provider.getThemeValue(),
            title: Text('Dark Theme'),
            subtitle: Text('Change theme from here'),
            onChanged: (Newvalue) async {
              SharedPreferences sp = await SharedPreferences.getInstance();
              ctx.read<Themeprovider>().ChangeTheme(Newvalue);
              sp.setBool(SplashScreenNotesAppState.ThemeValue, Newvalue);
              print(Newvalue);

              // setState(() {});
            },
          );
        },
      ),
    );
  }
}
