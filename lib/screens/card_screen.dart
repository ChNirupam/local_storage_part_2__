import 'package:flutter/material.dart';
import '../models/folder_model.dart';
import '../models/card_model.dart';
import '../repository/card_repository.dart';

class CardScreen extends StatefulWidget {
  final Folder folder;
  const CardScreen({super.key, required this.folder});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  final repo = CardRepository();
  List<CardModel> cards = [];

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  Future<void> _loadCards() async {
    final data = await repo.getCardsByFolder(widget.folder.id!);
    setState(() => cards = data);
  }

  Future<void> _addCard() async {
    if (cards.length >= 6) {
      _showDialog('Limit Reached', 'This folder can only hold 6 cards.');
      return;
    }

    final newCard = CardModel(
      name: 'Card ${cards.length + 1}',
      suit: widget.folder.name,
      imageUrl: _getImageUrl(widget.folder.name, cards.length + 1),
      folderId: widget.folder.id,
      createdAt: DateTime.now(),
    );

    await repo.insertCard(newCard);
    _loadCards();
  }

  String _getImageUrl(String suit, int number) {
  switch (suit) {
    case 'Hearts':
      return "https://deckofcardsapi.com/static/img/AH.png"; // Ace of Hearts
    case 'Spades':
      return "https://deckofcardsapi.com/static/img/AS.png"; // Ace of Spades
    case 'Diamonds':
      return "https://deckofcardsapi.com/static/img/AD.png"; // Ace of Diamonds
    case 'Clubs':
      return "https://deckofcardsapi.com/static/img/AC.png"; // Ace of Clubs
    default:
      return "https://deckofcardsapi.com/static/img/back.png"; // Card back fallback
  }
}


  Future<void> _deleteCard(int id) async {
    await repo.deleteCard(id);
    _loadCards();
  }

  void _showDialog(String title, String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(msg),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.folder.name)),
      floatingActionButton: FloatingActionButton(
        onPressed: _addCard,
        child: const Icon(Icons.add),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: cards.length,
        itemBuilder: (_, index) {
          final card = cards[index];
          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(card.imageUrl, height: 90),
                Text(card.name),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteCard(card.id!),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
