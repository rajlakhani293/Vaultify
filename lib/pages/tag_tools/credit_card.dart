import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaultify/pages/tag_tools/card_view.dart';
import 'package:vaultify/utils/haptic_helper.dart';
import 'package:vaultify/widgets/tools/handle_add_card.dart';
import 'package:vaultify/pages/tag_tools/show_edit_card_dialog.dart';

class CreditCard extends StatefulWidget {
  const CreditCard({super.key});

  @override
  State<CreditCard> createState() => _CreditCardState();
}

class _CreditCardState extends State<CreditCard> {
  final List<Map<String, String>> _cards = [];

  void _addCard(Map<String, String> cardData) {
    setState(() {
      _cards.add(cardData);
    });
  }

  void _openAddCardDialog() {
    showAddCardDialog(context, cardType: "Credit", onCardSaved: _addCard);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: _cards.isEmpty
          ? Center(
              child: ElevatedButton(
                onPressed: _openAddCardDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.white : Colors.black,
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'inter',
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Add Credit Card'),
              ),
            )
          : Column(
              children: [
                SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: _cards.length,
                    itemBuilder: (context, index) {
                      final card = _cards[index];
                      return GestureDetector(
                        onLongPress: () async{
                          await HapticHelper.heavy();
                          _showCardOptionsDialog(context, index, card);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          child: CardView(
                            cardHolder: card['name']!,
                            cardNumber: card['number']!,
                            expiryDate: card['expiry']!,
                            cvv: card['cvv']!,
                            bankName: card['bank']!,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: ElevatedButton(
                    onPressed: _openAddCardDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'inter',
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add),
                        SizedBox(width: 8),
                        Text('Add Another Card'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  void _showCardOptionsDialog(
    BuildContext context,
    int index,
    Map<String, String> card,
  ) {

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 180,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CardView(
                  cardHolder: card['name']!,
                  cardNumber: card['number']!,
                  expiryDate: card['expiry']!,
                  cvv: card['cvv']!,
                  bankName: card['bank']!,
                ),
              ),
              const Divider(height: 1),
              // Options
              _buildDialogOption(
                icon: Icons.share,
                text: 'Share Card',
                onTap: () {
                  Navigator.pop(context);
                  final data =
                      '''
*Card Details*

Bank: ${card['bank']}
Holder: ${card['name']}
Number: ${card['number']}
Expiry: ${card['expiry']}
CVV: ${card['cvv']}
''';

                  Share.share(data);
                },
              ),

              _buildDialogOption(
                icon: Icons.edit,
                text: 'Edit Card',
                onTap: () {
                  Navigator.pop(context);
                  showEditCardDialog(
                    context: context,
                    index: index,
                    oldCard: _cards[index],
                    onCardUpdated: (updatedIndex, updatedCard) {
                      setState(() {
                        _cards[updatedIndex] = updatedCard;
                      });
                    },
                  );
                },
              ),

              _buildDialogOption(
                icon: Icons.delete,
                text: 'Delete',
                iconColor: Colors.red,
                textColor: Colors.red,
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _cards.removeAt(index);
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDialogOption({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color iconColor = Colors.black,
    Color textColor = Colors.black,
  }) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(icon, color: iconColor),
      title: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontFamily: 'inter',
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
