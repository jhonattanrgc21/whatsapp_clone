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
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
            color: iconColorAndAppBarTitle,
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
