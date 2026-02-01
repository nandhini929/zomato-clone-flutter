// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
      ),
      body: ListView(
        children: [
          // Profile Header
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFF4CAF50),
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'John Doe',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'john.doe@example.com',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Edit Profile'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // App Settings
          _buildSection('App Settings', Icons.settings, [
            _buildSettingItem(
              'Notifications',
              Icons.notifications,
              Switch(
                value: _notifications,
                onChanged: (value) {
                  setState(() {
                    _notifications = value;
                  });
                },
              ),
            ),
            _buildSettingItem(
              'Dark Mode',
              Icons.dark_mode,
              Switch(
                value: _darkMode,
                onChanged: (value) {
                  setState(() {
                    _darkMode = value;
                  });
                },
              ),
            ),
            _buildSettingItem(
              'Language',
              Icons.language,
              DropdownButton<String>(
                value: _language,
                items: ['English', 'Tamil', 'Hindi', 'Spanish']
                    .map((lang) => DropdownMenuItem(
                          value: lang,
                          child: Text(lang),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _language = value!;
                  });
                },
              ),
            ),
          ]),
          
          // Data Management
          _buildSection('Data Management', Icons.storage, [
            _buildSettingItem(
              'Export Data',
              Icons.upload,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _exportData,
              ),
            ),
            _buildSettingItem(
              'Backup Data',
              Icons.backup,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _backupData,
              ),
            ),
            _buildSettingItem(
              'Clear Completed',
              Icons.delete_sweep,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _clearCompleted,
              ),
            ),
          ]),
          
          // Support
          _buildSection('Support', Icons.help, [
            _buildSettingItem(
              'Help & FAQ',
              Icons.help_center,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _openHelp,
              ),
            ),
            _buildSettingItem(
              'Contact Us',
              Icons.email,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _contactUs,
              ),
            ),
            _buildSettingItem(
              'Rate App',
              Icons.star,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _rateApp,
              ),
            ),
          ]),
          
          // About
          _buildSection('About', Icons.info, [
            _buildSettingItem(
              'Version',
              Icons.apps,
              const Text('1.0.0'),
            ),
            _buildSettingItem(
              'Privacy Policy',
              Icons.privacy_tip,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _openPrivacyPolicy,
              ),
            ),
            _buildSettingItem(
              'Terms of Service',
              Icons.description,
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _openTerms,
              ),
            ),
          ]),
          
          const SizedBox(height: 30),
          
          // Logout Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFF4CAF50)),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, IconData icon, Widget trailing) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: trailing,
    );
  }

  void _exportData() {
    // TODO: Implement export
    _showSnackbar('Export feature coming soon!');
  }

  void _backupData() {
    // TODO: Implement backup
    _showSnackbar('Backup feature coming soon!');
  }

  void _clearCompleted() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Completed Tasks'),
        content: const Text('Are you sure you want to delete all completed tasks?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Clear completed tasks
              _showSnackbar('Completed tasks cleared!');
              Navigator.pop(context);
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _openHelp() async {
    const url = 'https://help.example.com';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _contactUs() async {
    final email = 'mailto:support@example.com';
    if (await canLaunchUrl(Uri.parse(email))) {
      await launchUrl(Uri.parse(email));
    }
  }

  void _rateApp() async {
    const url = 'https://play.google.com/store/apps/details?id=com.example.app';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _openPrivacyPolicy() async {
    const url = 'https://example.com/privacy';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _openTerms() async {
    const url = 'https://example.com/terms';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Implement logout
              Navigator.popUntil(context, (route) => route.isFirst);
              _showSnackbar('Logged out successfully!');
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}