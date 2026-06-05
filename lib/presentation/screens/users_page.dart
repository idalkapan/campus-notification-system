import 'package:flutter/material.dart';

import '../../domain/models/app_user.dart';
import '../../domain/models/notification_channel.dart';
import '../../domain/models/registered_user.dart';
import '../providers/campus_app_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/user_card.dart';

/// Kullanıcı ekleme, arama ve listeleme sayfası.
class UsersPage extends StatefulWidget {
  const UsersPage({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final _nameController = TextEditingController();
  final _searchController = TextEditingController();

  CampusAppProvider get provider => widget.provider;

  @override
  void dispose() {
    _nameController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final users = provider.filteredUsers;
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 800;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Kullanıcılar',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildAddForm(context)),
              const SizedBox(width: 16),
              Expanded(flex: 2, child: _buildListSection(context, users)),
            ],
          )
        else ...[
          _buildAddForm(context),
          const SizedBox(height: 20),
          _buildListSection(context, users),
        ],
      ],
    );
  }

  Widget _buildAddForm(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Kullanıcı Ekle',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Kullanıcı adı',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => provider.newUserName = v,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<UserRole>(
              value: provider.newUserRole,
              decoration: const InputDecoration(
                labelText: 'Kullanıcı tipi',
                border: OutlineInputBorder(),
              ),
              items: UserRole.values
                  .map((r) => DropdownMenuItem(value: r, child: Text(r.label)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => provider.newUserRole = v);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<NotificationChannel>(
              value: provider.newUserChannel,
              decoration: const InputDecoration(
                labelText: 'Bildirim tercihi',
                border: OutlineInputBorder(),
              ),
              items: NotificationChannel.values
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => provider.newUserChannel = v);
              },
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                provider.newUserName = _nameController.text;
                provider.addUser();
                _nameController.clear();
                setState(() {});
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Listeye Ekle'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListSection(BuildContext context, List<RegisteredUser> users) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Kullanıcı ara...',
            prefixIcon: const Icon(Icons.search),
            border: const OutlineInputBorder(),
            suffixIcon: provider.userSearchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      provider.userSearchQuery = '';
                      setState(() {});
                    },
                  )
                : null,
          ),
          onChanged: (v) {
            provider.userSearchQuery = v;
            setState(() {});
          },
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: const Text('Tümü'),
                selected: provider.userRoleFilter == null,
                onSelected: (_) {
                  provider.userRoleFilter = null;
                  setState(() {});
                },
              ),
              const SizedBox(width: 8),
              ...UserRole.values.map(
                (role) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(role.label),
                    selected: provider.userRoleFilter == role,
                    onSelected: (_) {
                      provider.userRoleFilter = role;
                      setState(() {});
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '${users.length} kullanıcı',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        if (users.isEmpty)
          const SizedBox(
            height: 200,
            child: EmptyState(
              icon: Icons.people_outline,
              message: 'Kullanıcı bulunamadı.\nYeni kullanıcı ekleyin.',
            ),
          )
        else
          ...users.map(
            (registered) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: UserCard(
                registered: registered,
                onChannelChanged: (channel) {
                  provider.updateUserChannel(registered.user.id, channel);
                  setState(() {});
                },
              ),
            ),
          ),
      ],
    );
  }
}
