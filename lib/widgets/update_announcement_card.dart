import "package:flutter/material.dart";

import "../services/update_announcement.dart";

class UpdateAnnouncementCard extends StatefulWidget {
  final String language;
  final bool premium;

  const UpdateAnnouncementCard({
    super.key,
    required this.language,
    required this.premium,
  });

  @override
  State<UpdateAnnouncementCard> createState() => _UpdateAnnouncementCardState();
}

class _UpdateAnnouncementCardState extends State<UpdateAnnouncementCard> {
  bool _visible = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final visible = await UpdateAnnouncement.shouldShow();
      if (mounted) {
        setState(() => _visible = visible);
      }
    } catch (_) {
      // A storage error must not block learning.
    }
  }

  Future<void> _dismiss() async {
    setState(() => _saving = true);
    try {
      await UpdateAnnouncement.markSeen();
      if (mounted) {
        setState(() => _visible = false);
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();

    final lang = widget.language;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      key: const ValueKey("update_announcement_2027"),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFFCC604)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.auto_awesome_rounded,
                  color: Color(0xFFFCC604),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    UpdateAnnouncement.title(lang),
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            for (final item in UpdateAnnouncement.features(lang))
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFFFCC604),
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Text(
              UpdateAnnouncement.accessMessage(lang, widget.premium),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            FilledButton(
              key: const ValueKey("dismiss_update_2027"),
              onPressed: _saving ? null : _dismiss,
              child: Text(UpdateAnnouncement.continueLabel(lang)),
            ),
          ],
        ),
      ),
    );
  }
}
