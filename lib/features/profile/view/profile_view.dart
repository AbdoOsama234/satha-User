import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:satha_user/features/profile/view/wallet_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  static const _bg = Color(0xFF0F1115);
  static const _card = Color(0xFF161A22);
  static const _border = Color(0xFF232833);
  static const _accent = Color(0xFF6C8CFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'My_profile'.tr(), // 🔹 استخدم الترجمة
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          /// 🔁 زر تغيير اللغة
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  if (context.locale.languageCode == 'ar') {
                    context.setLocale(const Locale('en'));
                  } else {
                    context.setLocale(const Locale('ar'));
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _card,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        context.locale.languageCode == 'ar'
                            ? '🇺🇸'
                            : '🇸🇦',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        context.locale.languageCode == 'ar'
                            ? 'EN'
                            : 'AR',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 👤 User Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _border),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: _accent,
                    child: Icon(
                      Icons.person,
                      size: 36,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'عبدالرحمن أسامة', // ممكن تخلي الاسم ديناميكي بعدين
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '+20 10 1234 5678',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// ⚙️ Menu
            _ProfileItem(
              icon: Icons.edit,
              title: 'Edit'.tr(),
              onTap: () {},
            ),
            _ProfileItem(
              icon: Icons.wallet,
              title: 'Wallet'.tr(),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => WalletView()),
                );
              },
            ),
            _ProfileItem(
              icon: Icons.support_agent,
              title: 'Support'.tr(),
              onTap: () {},
            ),

            const SizedBox(height: 12),

            /// 🚪 Logout
            _ProfileItem(
              icon: Icons.logout,
              title: 'Logout'.tr(),
              isDanger: true,
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _card,
        title: Text(
          'profile.logout'.tr(),
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          'profile.logout_confirm'.tr(),
          style: const TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('app.cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // logout logic
            },
            child: const Text(
              'خروج',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🧩 Profile Menu Item
class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDanger;

  const _ProfileItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF161A22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF232833)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: isDanger ? Colors.red : Colors.white,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDanger ? Colors.red : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
      ),
    );
  }
}
