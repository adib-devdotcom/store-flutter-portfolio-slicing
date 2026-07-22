import 'package:flutter/material.dart';
import '../../core/apps_model.dart';

class AppCard extends StatelessWidget {
  final AppItem app;
  final VoidCallback? onTap;

  const AppCard({super.key, required this.app, this.onTap});

  bool get _hasAssetIcon => app.icon.endsWith('.png');

  @override
  Widget build(BuildContext context) {
    final color = Color(int.parse(app.color.replaceFirst('#', '0xFF')));

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.2),
          child: _hasAssetIcon
              ? ClipOval(
                  child: Image.asset(
                    app.icon,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                )
              : Icon(Icons.apps, color: color),
        ),
        title: Text(app.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(app.description),
        trailing: app.isActive
            ? const Icon(Icons.chevron_right)
            : Chip(
                label: Text(
                  'Coming Soon',
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
                backgroundColor: Colors.grey[200],
                padding: EdgeInsets.zero,
                visualDensity: VisualDensity.compact,
              ),
        enabled: app.isActive,
        onTap: app.isActive ? onTap : null,
      ),
    );
  }
}
