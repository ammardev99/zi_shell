// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';
// import 'package:zitokit/app_shell/sand_box/test_shell_global.dart';

import '../../z_store/store_screen.dart';
import '../z_shell_io.dart';
import '../sand_box/test_shell_global.dart';

enum MenuGroup {
  userAccount,
  settings,
  support,
  other,
  appShell,
  store,
  development,
}

// Menu Model
class MenuModel {
  final IconData prefix;
  final String label;
  final MenuGroup group;
  // final MenuState state;
  final ZiTapAction action;

  const MenuModel({
    required this.prefix,
    required this.label,
    required this.group,
    // this.state = MenuState.enabled,
    required this.action,
  });
}

// Menu List
final List<MenuModel> menuList = [
  // --------------User Account--------------//
  MenuModel(
    prefix: Icons.store_mall_directory_rounded,
    label: 'Store Settings',
    group: MenuGroup.userAccount,
    action: ZiTapAction(type: ZiTapActionType.openPage, page: StoreMenuView()),
  ),
  // // Edit Profile
  MenuModel(
    prefix: Icons.person_outline_rounded,
    label: 'Edit Profile',
    group: MenuGroup.userAccount,
    action: ZiTapAction(
      type: ZiTapActionType.openPage,
      page: EditProfileView(),
    ),
  ),
  // Reset Password
  MenuModel(
    prefix: Icons.password_outlined,
    label: 'Reset Password',
    group: MenuGroup.userAccount,
    action: ZiTapAction(
      type: ZiTapActionType.openPage,
      page: ResetPasswordView(),
    ),
  ),

  // // Contact Us
  // MenuModel(
  //   prefix: Icons.settings_outlined,
  //   label: 'Contact Us',
  //   group: MenuGroup.userAccount,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: ContactUsView()),
  // ),
  // // Contact Us on whatsapp
  // MenuModel(
  //   prefix: Icons.forum_outlined,
  //   label: 'Contact Us',
  //   group: MenuGroup.userAccount,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: ContactUsView()),
  // ),
  // // Report a Bug
  // MenuModel(
  //   prefix: Icons.bug_report_outlined,
  //   label: 'Report a Bug',
  //   group: MenuGroup.settings,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: ReportBugView()),
  // ),
  // // help
  // MenuModel(
  //   prefix: Icons.help_outline_rounded,
  //   label: 'FAQs Help',
  //   group: MenuGroup.settings,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: FAQsView()),
  // ),
  // // theme
  // MenuModel(
  //   prefix: Icons.dark_mode_outlined,
  //   label: 'Dark Mode',
  //   group: MenuGroup.settings,
  //   action: ZiTapAction(type: ZiTapActionType.custom),
  // ),
  // // Help & Support
  // MenuModel(
  //   prefix: Icons.support_agent_rounded,
  //   label: 'Help & Support',
  //   group: MenuGroup.support,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: TestShellView()),
  // ),

  // --------------App Shell--------------//
  // About App
  MenuModel(
    prefix: Icons.info_outlined,
    label: 'About App',
    group: MenuGroup.appShell,
    action: ZiTapAction(type: ZiTapActionType.openPage, page: AboutPageView()),
  ),
  // Privacy Policy
  MenuModel(
    prefix: Icons.privacy_tip_outlined,
    label: 'Privacy Policy',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openPage,
      page: PrivacyPolicyPage(),
    ),
  ),
  // T&C
  MenuModel(
    prefix: Icons.list_alt_rounded,
    label: 'Terms & Conditions',
    group: MenuGroup.appShell,
    action: ZiTapAction(type: ZiTapActionType.openPage, page: TermsPageView()),
  ),
  // Share App
  MenuModel(
    prefix: Icons.share_outlined,
    label: 'Share App',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.share,
      text: "Install This App ${ZiStore.app.info.appName}", //Test
      link:
          "https://play.google.com/store/apps/details?id=${ZiStore.store.packageId}", // link
    ),
  ),
  // Disclaimer
  // MenuModel(
  //   prefix: Icons.cast_outlined,
  //   label: 'Disclaimer',
  //   group: MenuGroup.appShell,
  //   action: ZiTapAction(type: ZiTapActionType.openPage, page: DisclaimerPage()),
  // ),
  // Return & Refund Policy
  // MenuModel(
  //   prefix: Icons.reset_tv_rounded,
  //   label: 'Return & Refund Policy',
  //   group: MenuGroup.appShell,
  //   action: ZiTapAction(
  //     type: ZiTapActionType.openPage,
  //     page: ReturnRefundPolicyPage(),
  //   ),
  // ),
  // Rate App
  MenuModel(
    prefix: Icons.star_rate_outlined,
    label: 'Rate App',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openUrl,
      url:
          'https://play.google.com/store/apps/details?id=${ZiStore.store.packageId}',
    ),
  ),

  // More Apps (this one is already correct)
  MenuModel(
    prefix: Icons.category_outlined,
    label: 'More Apps',
    group: MenuGroup.appShell,
    action: ZiTapAction(
      type: ZiTapActionType.openUrl,
      url:
          'https://play.google.com/store/apps/developer?id=${ZiStore.store.developerId}',
    ),
  ),
  // Logout

  // if
  // Test Page
  if (AppConfig.environment == ZiEnvironment.development) ...{
    // Store
    MenuModel(
      // prefix: Icons.adb,
      prefix: Icons.apps,
      label: 'Play Services',
      group: MenuGroup.userAccount,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: StoreHomeScreen(),
      ),
    ), //Shell Iamges
    MenuModel(
      prefix: Icons.developer_mode,
      label: 'Shell Assets Images',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: ShellAssetsScreen(),
      ),
    ),
    //Test Shell
    MenuModel(
      prefix: Icons.developer_mode,
      label: 'Test Shell',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: TestShellView(),
      ),
    ),
    //Test Shell Widgets
    MenuModel(
      prefix: Icons.developer_board_rounded,
      label: 'Test Shell Widgets',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: TestShellWidgetsView(),
      ),
    ),
    //Test Shell Widgets
    MenuModel(
      prefix: Icons.developer_board_rounded,
      label: 'Shell Global Widgets',
      group: MenuGroup.development,
      action: ZiTapAction(
        type: ZiTapActionType.openPage,
        page: TestShellGlobalView(),
      ),
    ),
  },
];

// ----------------- Featch Menu -----------------//
Widget buildGroupedMenu(
  BuildContext context, {
  List<MenuGroup>? groups,
  bool showGroupTitle = false,
}) {
  final effectiveGroups = groups ?? MenuGroup.values;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: effectiveGroups.map((group) {
      final items = menuList
          // .where((e) => e.group == group && e.state != MenuState.hidden)
          .where((e) => e.group == group)
          .toList();
      if (items.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showGroupTitle)
            Padding(
              padding: const EdgeInsets.only(top: 12, left: 12, bottom: 4),
              child: Text(
                group.name.toUpperCase(),
                style: ZiTypoStyles.caption,
              ),
            ),
          ...items.map((item) {
            return ZiMenuTile1(
              icon: item.prefix,
              iconPrefixColor: item.label == "Logout"
                  ? Colors.red
                  : Colors.grey,
              label: item.label,
              action: item.action,
              // enabled: item.state == MenuState.enabled,
              // action:  item.state == MenuState.enabled ? item.action : null,
            );
          }),
        ],
      );
    }).toList(),
  );
}
