import 'package:flutter/material.dart';

import '../../domain/models/announcement_audience.dart';
import '../../domain/models/announcement_type.dart';
import '../providers/campus_app_provider.dart';

/// Duyuru oluşturma ve hedef kitle seçimi.
class CreateAnnouncementPage extends StatefulWidget {
  const CreateAnnouncementPage({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  State<CreateAnnouncementPage> createState() => _CreateAnnouncementPageState();
}

class _CreateAnnouncementPageState extends State<CreateAnnouncementPage> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  CampusAppProvider get provider => widget.provider;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final maxWidth =
        MediaQuery.sizeOf(context).width >= 600 ? 560.0 : double.infinity;
    final previewTargets = provider.resolvePreviewTargets();

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Duyuru Oluştur',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              'Hedef kitleyi seçerek duyuruyu yayınlayın',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Duyuru başlığı',
                        prefixIcon: Icon(Icons.title),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) => provider.announcementTitle = v,
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _bodyController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Duyuru açıklaması',
                        prefixIcon: Icon(Icons.description_outlined),
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) => provider.announcementBody = v,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<AnnouncementType>(
                      value: provider.announcementType,
                      decoration: const InputDecoration(
                        labelText: 'Duyuru tipi',
                        border: OutlineInputBorder(),
                      ),
                      items: AnnouncementType.values
                          .map(
                            (t) => DropdownMenuItem(
                              value: t,
                              child: Text(t.label),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => provider.announcementType = v);
                      },
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Duyuru kime gönderilecek?',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    ...AnnouncementAudience.values.map(_audienceTile),
                    if (provider.announcementAudience ==
                        AnnouncementAudience.selected) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Kullanıcıları seçin',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      if (provider.users.isEmpty)
                        Text(
                          'Önce Kullanıcılar sekmesinden kullanıcı ekleyin.',
                          style: TextStyle(color: colorScheme.error),
                        )
                      else
                        ...provider.users.map(
                          (registered) => CheckboxListTile(
                            value: provider.selectedTargetUserIds
                                .contains(registered.user.id),
                            onChanged: (v) {
                              provider.toggleTargetUser(
                                registered.user.id,
                                v ?? false,
                              );
                              setState(() {});
                            },
                            title: Text(registered.user.fullName),
                            subtitle: Text(registered.user.role.label),
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                    ],
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceVariant.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Önizleme: ${previewTargets.length} kişiye gidecek',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: provider.isPublishing ||
                              provider.users.isEmpty ||
                              previewTargets.isEmpty
                          ? null
                          : () async {
                              provider.announcementTitle =
                                  _titleController.text;
                              provider.announcementBody = _bodyController.text;
                              await provider.publishAnnouncement();
                              _titleController.clear();
                              _bodyController.clear();
                              setState(() {});
                            },
                      icon: provider.isPublishing
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.send_outlined),
                      label: Text(
                        provider.isPublishing
                            ? 'Yayınlanıyor...'
                            : 'Duyuruyu Yayınla',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _audienceTile(AnnouncementAudience audience) {
    return RadioListTile<AnnouncementAudience>(
      value: audience,
      groupValue: provider.announcementAudience,
      onChanged: (v) {
        if (v != null) {
          setState(() => provider.announcementAudience = v);
        }
      },
      title: Text(audience.label),
      contentPadding: EdgeInsets.zero,
    );
  }
}
