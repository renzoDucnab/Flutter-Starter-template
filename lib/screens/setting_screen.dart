import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app/widgets/custom_list_tile.dart';
import 'package:my_app/widgets/custom_single_section.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        child: ListView(
          children: [
            SingleSection(
              title: "General",
              children: [
                const CustomListTile(
                  title: "About Phone",
                  icon: CupertinoIcons.device_phone_portrait,
                ),
                CustomListTile(
                  title: "Dark Mode",
                  icon: CupertinoIcons.moon,
                  trailing: CupertinoSwitch(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                const CustomListTile(
                  title: "System Apps Updater",
                  icon: CupertinoIcons.cloud_download,
                ),
                const CustomListTile(
                  title: "Security Status",
                  icon: CupertinoIcons.lock_shield,
                ),
              ],
            ),

            SingleSection(
              title: "Network",
              children: [
                const CustomListTile(
                  title: "SIM Cards and Networks",
                  icon: Icons.sd_card_outlined,
                ),
                CustomListTile(
                  title: "Wi-Fi",
                  icon: CupertinoIcons.wifi,
                  trailing: CupertinoSwitch(value: true, onChanged: (val) {}),
                ),
                CustomListTile(
                  title: "Bluetooth",
                  icon: CupertinoIcons.bluetooth,
                  trailing: CupertinoSwitch(value: false, onChanged: (val) {}),
                ),
                const CustomListTile(
                  title: "VPN",
                  icon: CupertinoIcons.desktopcomputer,
                ),
              ],
            ),
            SingleSection(
              title: "Privacy and Security",
              children: [
                CustomListTile(
                  title: "Multiple Users",
                  icon: CupertinoIcons.person_2,
                ),
                CustomListTile(title: "Lock Screen", icon: CupertinoIcons.lock),
                CustomListTile(
                  title: "Display",
                  icon: CupertinoIcons.brightness,
                ),
                CustomListTile(
                  title: "Sound and Vibration",
                  icon: CupertinoIcons.speaker_2,
                ),
                CustomListTile(
                  title: "Themes",
                  icon: CupertinoIcons.paintbrush,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
