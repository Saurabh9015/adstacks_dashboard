import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFEDF2F7))),
      ),
      child: Column(
        children: [
          _buildLogo(),
          const Divider(indent: 20, endIndent: 20, color: Color(0xFFF1F4FA)),
          const SizedBox(height: 10),
          const _ProfileSection(),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                _SidebarItem(icon: Icons.home_rounded, label: 'Home', isActive: true),
                _SidebarItem(icon: Icons.people_alt_outlined, label: 'Employees'),
                _SidebarItem(icon: Icons.checklist_rtl_rounded, label: 'Attendance'),
                _SidebarItem(icon: Icons.calendar_month_outlined, label: 'Summary'),
                _SidebarItem(icon: Icons.info_outline_rounded, label: 'Information'),
                SizedBox(height: 20),
                _SidebarCategoryHeader(title: 'WORKSPACES'),
                _SidebarItem(icon: Icons.business_center_outlined, label: 'Adstacks', hasTrailing: true),
                _SidebarItem(icon: Icons.account_balance_wallet_outlined, label: 'Finance', hasTrailing: true),
                SizedBox(height: 30),
                _SidebarItem(icon: Icons.settings_outlined, label: 'Setting'),
                _SidebarItem(icon: Icons.logout_rounded, label: 'Logout'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Image.asset(
        'assets/images/logo.jpeg',
        height: 70,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.red),
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.orange.shade400, width: 2)),
/*
          child: const CircleAvatar(radius: 35, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32')),
*/
          // Inside _ProfileSection build method
          // Inside _ProfileSection
          child: const CircleAvatar(
            radius: 35,
            backgroundColor: Color(0xFFF4F7FE),
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=150&auto=format&fit=crop',
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('Pooja Mishra', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF2B3674))),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(20)),
          child: const Text('Admin', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool hasTrailing;
  const _SidebarItem({required this.icon, required this.label, this.isActive = false, this.hasTrailing = false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: isActive ? const Color(0xFF4318FF) : const Color(0xFFA3AED0)),
      title: Text(label, style: TextStyle(color: isActive ? const Color(0xFF2B3674) : const Color(0xFFA3AED0), fontWeight: isActive ? FontWeight.bold : FontWeight.w500)),
      trailing: hasTrailing ? const Icon(Icons.keyboard_arrow_down_rounded, size: 18) : null,
      onTap: () {},
    );
  }
}

class _SidebarCategoryHeader extends StatelessWidget {
  final String title;
  const _SidebarCategoryHeader({required this.title});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFA3AED0))),
          const Icon(Icons.add, size: 16, color: Color(0xFFA3AED0)),
        ],
      ),
    );
  }
}
