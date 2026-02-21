import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  String _languageSelected = '中文';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 通知设置
          _buildSectionTitle('通知设置'),
          SwitchListTile(
            title: const Text('启用推送通知'),
            subtitle: const Text('接收飞行任务和系统通知'),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
            activeThumbColor: Colors.blueAccent,
          ),
          const Divider(),

          // 显示设置
          _buildSectionTitle('显示设置'),
          SwitchListTile(
            title: const Text('深色模式'),
            subtitle: const Text('保护眼睛，降低功耗'),
            value: _darkModeEnabled,
            onChanged: (value) {
              setState(() {
                _darkModeEnabled = value;
              });
            },
            activeThumbColor: Colors.blueAccent,
          ),
          const Divider(),

          // 语言设置
          _buildSectionTitle('语言设置'),
          ListTile(
            title: const Text('应用语言'),
            subtitle: Text(_languageSelected),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              _showLanguageDialog();
            },
          ),
          const Divider(),

          // 关于设置
          _buildSectionTitle('关于'),
          ListTile(
            title: const Text('软件版本'),
            subtitle: const Text('v0.5.0 Beta'),
          ),
          const SizedBox(height: 10),
          ListTile(
            title: const Text('帮助与反馈'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('感谢您的反馈！'))
              );
            },
          ),
          const SizedBox(height: 20),

          // 清除缓存按钮
          FilledButton.icon(
            onPressed: () {
              _showClearCacheDialog();
            },
            icon: const Icon(Icons.delete_outline),
            label: const Text('清除缓存'),
            style: FilledButton.styleFrom(backgroundColor: Colors.orange),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('选择语言'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildLanguageOption('中文'),
                _buildLanguageOption('English'),
                _buildLanguageOption('日本語'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLanguageOption(String language) {
    return ListTile(
      title: Text(language),
      trailing: _languageSelected == language
          ? const Icon(Icons.check, color: Colors.blueAccent)
          : null,
      onTap: () {
        setState(() {
          _languageSelected = language;
        });
        Navigator.pop(context);
      },
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('清除缓存'),
          content: const Text('确定要清除所有缓存数据吗？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('缓存已清除'))
                );
              },
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('清除'),
            ),
          ],
        );
      },
    );
  }
}
