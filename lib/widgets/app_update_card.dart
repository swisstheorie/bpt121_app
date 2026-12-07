import "package:flutter/material.dart";

import "../services/app_update_service.dart";

class AppUpdateCard extends StatefulWidget {
  final String language;
  final Future<bool> Function() check;
  final Future<bool> Function() openStore;

  const AppUpdateCard({
    super.key,
    required this.language,
    this.check = AppUpdateService.check,
    this.openStore = AppUpdateService.openStore,
  });

  @override
  State<AppUpdateCard> createState() => _AppUpdateCardState();
}

class _AppUpdateCardState extends State<AppUpdateCard> {
  static Future<bool>? _sessionCheck;
  static bool _dismissedForSession = false;

  bool _visible = false;
  bool _opening = false;

  String tr(String de, String fr, String it) {
    if (widget.language == "fr") return fr;
    if (widget.language == "it") return it;
    return de;
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final bool available;

      if (widget.check == AppUpdateService.check) {
        if (_dismissedForSession) return;
        available = await (_sessionCheck ??= widget.check());
      } else {
        available = await widget.check();
      }

      if (mounted) {
        setState(() => _visible = available);
      }
    } catch (_) {
      // Learning remains available even when the store is unavailable.
    }
  }

  Future<void> _open() async {
    if (_opening) return;
    setState(() => _opening = true);

    var success = false;

    try {
      success = await widget.openStore();
    } catch (_) {
      success = false;
    }

    if (!mounted) return;
    setState(() => _opening = false);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            tr(
              "Der Store konnte nicht geöffnet werden.",
              "Impossible d’ouvrir la boutique.",
              "Impossibile aprire lo store.",
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Card(
        key: const Key("app_update_available"),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.system_update),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      tr(
                        "Neue Version verfügbar",
                        "Nouvelle version disponible",
                        "Nuova versione disponibile",
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                tr(
                  "Aktualisieren Sie die App auf die neueste Version.",
                  "Mettez à jour l’application vers la dernière version.",
                  "Aggiorna l’app alla versione più recente.",
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton(
                    key: const Key("open_update_store"),
                    onPressed: _opening ? null : _open,
                    child: Text(
                      tr(
                        "Jetzt aktualisieren",
                        "Mettre à jour",
                        "Aggiorna ora",
                      ),
                    ),
                  ),
                  TextButton(
                    key: const Key("dismiss_store_update"),
                    onPressed: () {
                      if (widget.check == AppUpdateService.check) {
                        _dismissedForSession = true;
                      }
                      setState(() => _visible = false);
                    },
                    child: Text(tr("Später", "Plus tard", "Più tardi")),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
