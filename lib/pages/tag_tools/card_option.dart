import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaultify/pages/tag_tools/credit_card.dart';
import 'package:vaultify/pages/tag_tools/debit_card.dart';
import 'package:vaultify/utils/haptic_helper.dart';

class CardOption extends StatefulWidget {
  const CardOption({super.key});

  @override
  State<CardOption> createState() => _CardOptionState();
}

class _CardOptionState extends State<CardOption>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Choose Card Type',
          style: TextStyle(fontFamily: 'inter'),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: isDark ? Colors.black : Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: isDark ? Colors.white : Colors.black,
          labelStyle: TextStyle(
            fontFamily: 'inter',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelColor: Colors.grey,
          indicatorColor: Theme.of(context).colorScheme.primary,
          tabs: [
            Tab(text: 'Credit Card'),
            Tab(text: 'Debit Card'),
          ],
        ),
        elevation: 2,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_outlined),
          onPressed: () async{
            await HapticHelper.medium();
            Navigator.pop(context);
          },
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [CreditCard(), DebitCard()],
      ),
    );
  }
}
