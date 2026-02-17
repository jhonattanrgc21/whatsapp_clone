import 'package:flutter/material.dart';

final iconColorAndAppBarTitle = Colors.white;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Whatsapp Clone',
          style: TextStyle(color: iconColorAndAppBarTitle),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
            color: iconColorAndAppBarTitle,
          ),
          PopupMenuButton(
            onSelected: (value) => debugPrint('Selected: $value'),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'new_group', child: Text('New Group')),
              const PopupMenuItem(
                value: 'new_broadcast',
                child: Text('New Broadcast'),
              ),
              const PopupMenuItem(
                value: 'linked_devices',
                child: Text('Linked Devices'),
              ),
              const PopupMenuItem(
                value: 'whatsapp_web',
                child: Text('Whatsapp Web'),
              ),
              const PopupMenuItem(
                value: 'starred_messages',
                child: Text('Starred Messages'),
              ),
              const PopupMenuItem(value: 'settings', child: Text('Settings')),
            ],
          ),
        ],
        bottom: TabBar(
          labelStyle: const TextStyle(fontWeight: FontWeight.w500),
          labelColor: iconColorAndAppBarTitle,
          unselectedLabelColor: Colors.grey[300],
          indicatorColor: iconColorAndAppBarTitle,
          tabs: [
            Tab(icon: Icon(Icons.camera_alt)),
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
          ],
          controller: _tabController,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Center(child: Text('Camera Screen')),
          Center(child: Text('Chats Screen')),
          Center(child: Text('Status Screen')),
          Center(child: Text('Calls Screen')),
        ],
      ),
    );
  }
}
