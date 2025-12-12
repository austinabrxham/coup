// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Lock to portrait mode initially
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[900],
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white, width: 2),
          ),
        ),
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 80),
            const Spacer(),
            // Main Heading
            const Text(
              'C O U P',
              style: TextStyle(
                color: Colors.white,
                fontSize: 72,
                fontWeight: FontWeight.bold,
                letterSpacing: 8,
              ),
            ),
            const SizedBox(height: 60),
            // Play Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlayerCountPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'PLAY',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

class PlayerCountPage extends StatefulWidget {
  const PlayerCountPage({super.key});

  @override
  State<PlayerCountPage> createState() => _PlayerCountPageState();
}

class _PlayerCountPageState extends State<PlayerCountPage> {
  int selectedPlayerCount = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Select Number of Players',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            // Player Count Selection
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 20,
              ),
              child: Column(
                children: List.generate(
                  5,
                  (index) {
                    int playerCount = index + 2;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedPlayerCount = playerCount;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),
                          decoration: BoxDecoration(
                            color: selectedPlayerCount == playerCount
                                ? Colors.white
                                : Colors.transparent,
                            border: Border.all(
                              color: Colors.white,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '$playerCount Players',
                            style: TextStyle(
                              color: selectedPlayerCount == playerCount
                                  ? Colors.black
                                  : Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),
            // Next Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlayerNamesPage(
                      playerCount: selectedPlayerCount,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'NEXT',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PlayerNamesPage extends StatefulWidget {
  final int playerCount;

  const PlayerNamesPage({
    super.key,
    required this.playerCount,
  });

  @override
  State<PlayerNamesPage> createState() => _PlayerNamesPageState();
}

class _PlayerNamesPageState extends State<PlayerNamesPage> {
  late List<TextEditingController> nameControllers;

  @override
  void initState() {
    super.initState();
    nameControllers = List.generate(
      widget.playerCount,
      (index) => TextEditingController(text: 'Player ${index + 1}'),
    );
  }

  @override
  void dispose() {
    for (var controller in nameControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            children: [
              const Text(
                'Enter Player Names',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              // Player Name Input Fields
              ...List.generate(
                widget.playerCount,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Player ${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: nameControllers[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        cursorColor: Colors.white,
                        decoration: InputDecoration(
                          hintText: 'Enter name',
                          hintStyle: TextStyle(
                            color: Colors.grey[600],
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Start Game Button
              ElevatedButton(
                onPressed: () {
                  List<String> playerNames = nameControllers
                      .map((controller) =>
                          controller.text.isEmpty ? 'Player' : controller.text)
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GameBoardPage(
                        playerCount: widget.playerCount,
                        playerNames: playerNames,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 60,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'START GAME',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum CardType { duke, ambassador, captain, assassin, contessa }

class Card {
  final CardType type;
  bool isFlipped = false;

  Card({required this.type});

  String get displayName {
    switch (type) {
      case CardType.duke:
        return 'DUKE';
      case CardType.ambassador:
        return 'AMBASSADOR';
      case CardType.captain:
        return 'CAPTAIN';
      case CardType.assassin:
        return 'ASSASSIN';
      case CardType.contessa:
        return 'CONTESSA';
    }
  }

  String get imagePath {
    switch (type) {
      case CardType.duke:
        return 'images/DUKE.png';
      case CardType.ambassador:
        return 'images/AMBASSADOR.png';
      case CardType.captain:
        return 'images/CAPTAIN.png';
      case CardType.assassin:
        return 'images/ASSASSIN.png';
      case CardType.contessa:
        return 'images/CONTESSA.png';
    }
  }

  Color get displayColor {
    switch (type) {
      case CardType.duke:
        return Colors.blue;
      case CardType.ambassador:
        return Colors.purple;
      case CardType.captain:
        return Colors.red;
      case CardType.assassin:
        return Colors.orange;
      case CardType.contessa:
        return Colors.green;
    }
  }
}

class Player {
  final String name;
  int coins = 2;
  late List<Card> cards;

  Player({required this.name});
}

class GameBoardPage extends StatefulWidget {
  final int playerCount;
  final List<String> playerNames;

  const GameBoardPage({
    super.key,
    required this.playerCount,
    required this.playerNames,
  });

  @override
  State<GameBoardPage> createState() => _GameBoardPageState();
}

class _GameBoardPageState extends State<GameBoardPage> {
  late List<Player> players;
  late List<Card> courtDeck;
  Card? expandedCard;
  int? selectedPlayerIndex;

  @override
  void initState() {
    super.initState();
    // Switch to landscape mode for game board
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _initializeGame();
  }

  @override
  void dispose() {
    // Reset to portrait mode when leaving game board
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    super.dispose();
  }

  void _initializeGame() {
    // Create deck with 3 cards of each type
    List<Card> deck = [];
    for (var type in CardType.values) {
      for (int i = 0; i < 3; i++) {
        deck.add(Card(type: type));
      }
    }

    // Shuffle the deck
    deck.shuffle();

    // Initialize players with names and coins
    players = List.generate(
      widget.playerCount,
      (index) {
        Player player = Player(name: widget.playerNames[index]);
        player.cards = [deck.removeAt(0), deck.removeAt(0)];
        return player;
      },
    );

    // Remaining cards form the court deck
    courtDeck = deck;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: GestureDetector(
          onTap: () {
            _showRulesPage(context);
          },
          child: const Text(
            'COUP',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Center(
            child: _buildGameBoard(),
          ),
          if (expandedCard != null) _buildExpandedCardSpotlight(expandedCard!),
          if (selectedPlayerIndex != null)
            _buildPlayerActionMenu(selectedPlayerIndex!),
        ],
      ),
    );
  }

  Widget _buildGameBoard() {
    int playerCount = widget.playerCount;

    if (playerCount == 2) {
      return _buildTwoPlayerBoard();
    } else if (playerCount == 3) {
      return _buildThreePlayerBoard();
    } else if (playerCount == 4) {
      return _buildFourPlayerBoard();
    } else if (playerCount == 5) {
      return _buildFivePlayerBoard();
    } else if (playerCount == 6) {
      return _buildSixPlayerBoard();
    }

    return Container();
  }

  Widget _buildTwoPlayerBoard() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Court Deck and Treasury - Center
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCourtDeck(),
                const SizedBox(width: 40),
                _buildTreasury(),
              ],
            ),
          ),
          // Player 1 - Top
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(0),
            ),
          ),
          // Player 2 - Bottom
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThreePlayerBoard() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Court Deck and Treasury - Center
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCourtDeck(),
                const SizedBox(width: 40),
                _buildTreasury(),
              ],
            ),
          ),
          // Player 1 - Top
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(0),
            ),
          ),
          // Player 2 - Bottom Left
          Positioned(
            bottom: 20,
            left: 20,
            child: _buildPlayerButton(1),
          ),
          // Player 3 - Bottom Right
          Positioned(
            bottom: 20,
            right: 20,
            child: _buildPlayerButton(2),
          ),
        ],
      ),
    );
  }

  Widget _buildFourPlayerBoard() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Court Deck and Treasury - Center
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCourtDeck(),
                const SizedBox(width: 40),
                _buildTreasury(),
              ],
            ),
          ),
          // Player 1 - Top
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(0),
            ),
          ),
          // Player 2 - Right
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: _buildPlayerButton(1),
            ),
          ),
          // Player 3 - Bottom
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(2),
            ),
          ),
          // Player 4 - Left
          Positioned(
            left: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: _buildPlayerButton(3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFivePlayerBoard() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Court Deck and Treasury - Center
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCourtDeck(),
                const SizedBox(width: 40),
                _buildTreasury(),
              ],
            ),
          ),
          // Player 1 - Top
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(0),
            ),
          ),
          // Player 2 - Top Right
          Positioned(
            top: 60,
            right: 30,
            child: _buildPlayerButton(1),
          ),
          // Player 3 - Bottom Right
          Positioned(
            bottom: 60,
            right: 30,
            child: _buildPlayerButton(2),
          ),
          // Player 4 - Bottom Left
          Positioned(
            bottom: 60,
            left: 30,
            child: _buildPlayerButton(3),
          ),
          // Player 5 - Top Left
          Positioned(
            top: 60,
            left: 30,
            child: _buildPlayerButton(4),
          ),
        ],
      ),
    );
  }

  Widget _buildSixPlayerBoard() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Court Deck and Treasury - Center
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCourtDeck(),
                const SizedBox(width: 40),
                _buildTreasury(),
              ],
            ),
          ),
          // Player 1 - Top
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(0),
            ),
          ),
          // Player 2 - Top Right
          Positioned(
            top: 80,
            right: 20,
            child: _buildPlayerButton(1),
          ),
          // Player 3 - Bottom Right
          Positioned(
            bottom: 80,
            right: 20,
            child: _buildPlayerButton(2),
          ),
          // Player 4 - Bottom
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildPlayerButton(3),
            ),
          ),
          // Player 5 - Bottom Left
          Positioned(
            bottom: 80,
            left: 20,
            child: _buildPlayerButton(4),
          ),
          // Player 6 - Top Left
          Positioned(
            top: 80,
            left: 20,
            child: _buildPlayerButton(5),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerButton(int index) {
    Player player = players[index];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Player Profile Circle - Clickable
        GestureDetector(
          onTap: () {
            setState(() {
              selectedPlayerIndex = index;
            });
          },
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    selectedPlayerIndex == index ? Colors.yellow : Colors.white,
                width: selectedPlayerIndex == index ? 3 : 2,
              ),
              color: Colors.grey[900],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  player.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Coins Counter
        Text(
          'Coins: ${player.coins}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        // Player Cards
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            2,
            (cardIndex) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: _buildCardWidget(player.cards[cardIndex]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCardWidget(Card card) {
    bool isExpanded = expandedCard == card;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isExpanded) {
            expandedCard = null;
          } else {
            expandedCard = card;
          }
        });
      },
      child: isExpanded ? SizedBox.shrink() : _buildSmallCard(card),
    );
  }

  Widget _buildSmallCard(Card card) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 50,
      height: 70,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: !card.isFlipped
            ? Container(
                color: Colors.grey[850],
                child: Center(
                  child: Image.asset(
                    'images/card_back.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Text(
                          '?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              )
            : Image.asset(
                card.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[850],
                    child: Center(
                      child: Text(
                        card.displayName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 6,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _buildExpandedCardSpotlight(Card card) {
    return GestureDetector(
      onTap: () {
        setState(() {
          expandedCard = null;
        });
      },
      child: Container(
        color: Colors.black.withOpacity(0.7),
        child: Center(
          child: GestureDetector(
            onTap: () {
              setState(() {
                card.isFlipped = !card.isFlipped;
              });
            },
            onLongPress: card.isFlipped
                ? () {
                    _showGetNewCardDialog(card);
                  }
                : null,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Container(
                key: ValueKey(card.isFlipped),
                width: 250,
                height: 350,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: card.isFlipped
                      ? Image.asset(
                          card.imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[850],
                              child: Center(
                                child: Text(
                                  card.displayName,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : Container(
                          color: Colors.grey[850],
                          child: Center(
                            child: Image.asset(
                              'images/card_back.jpg',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Text(
                                    '?',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 64,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCourtDeck() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Court Deck',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 50,
          height: 70,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(6),
            color: Colors.grey[850],
          ),
          child: Stack(
            children: [
              // Card back image as background
              Image.asset(
                'images/card_back.jpg',
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              ),
              // Card count overlay
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  child: Text(
                    '${courtDeck.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTreasury() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Treasury',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 50,
          height: 70,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(6),
            color: Colors.grey[850],
          ),
          child: Image.asset(
            'images/treasury.png',
            width: 50,
            height: 70,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerActionMenu(int playerIndex) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPlayerIndex = null;
        });
      },
      child: Container(
        color: Colors.black.withOpacity(0.7),
        child: Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 300,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        '${players[playerIndex].name} - Actions',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Divider(color: Colors.white30),
                    // GENERAL ACTIONS
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'GENERAL',
                          style: TextStyle(
                            color: Colors.yellow[700],
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    _buildActionButton(
                      'Income (+1 coin)',
                      () {
                        setState(() {
                          players[playerIndex].coins += 1;
                          selectedPlayerIndex = null;
                        });
                      },
                    ),
                    _buildActionButton(
                      'Foreign Aid (+2 coins)',
                      () {
                        setState(() {
                          players[playerIndex].coins += 2;
                          selectedPlayerIndex = null;
                        });
                      },
                    ),
                    _buildActionButton(
                      'Coup (-7 coins)',
                      () {
                        setState(() {
                          players[playerIndex].coins =
                              (players[playerIndex].coins - 7).clamp(0, 20);
                          selectedPlayerIndex = null;
                        });
                      },
                      isNegative: true,
                    ),
                    const Divider(color: Colors.white30),
                    // SPECIFIC ACTIONS
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'SPECIFIC',
                          style: TextStyle(
                            color: Colors.cyan[300],
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    _buildActionButton(
                      'Tax (+3 coins)',
                      () {
                        setState(() {
                          players[playerIndex].coins += 3;
                          selectedPlayerIndex = null;
                        });
                      },
                    ),
                    _buildActionButton(
                      'Assassinate (-3 coins)',
                      () {
                        setState(() {
                          players[playerIndex].coins =
                              (players[playerIndex].coins - 3).clamp(0, 20);
                          selectedPlayerIndex = null;
                        });
                      },
                      isNegative: true,
                    ),
                    _buildActionButton(
                      'Rob (+2 coins)',
                      () {
                        setState(() {
                          players[playerIndex].coins += 2;
                          selectedPlayerIndex = null;
                        });
                      },
                    ),
                    _buildActionButton(
                      'Robbed (-2 coins)',
                      () {
                        setState(() {
                          players[playerIndex].coins =
                              (players[playerIndex].coins - 2).clamp(0, 20);
                          selectedPlayerIndex = null;
                        });
                      },
                      isNegative: true,
                    ),
                    _buildActionButton(
                      'Swap (Ambassador)',
                      () {
                        _showSwapCardsDialog(playerIndex);
                      },
                      isYellow: true,
                    ),
                    Padding(padding: const EdgeInsets.only(bottom: 16)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String text, VoidCallback onPressed,
      {bool isNegative = false, bool isYellow = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isYellow
              ? Colors.amber[700]
              : (isNegative ? Colors.red[700] : Colors.green[700]),
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Container(
          width: double.infinity,
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _showGetNewCardDialog(Card card) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            'Get New Card?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'This card will be shuffled into the court deck and you will draw a new card.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                _swapCardWithDeck(card);
                Navigator.of(context).pop();
                setState(() {
                  expandedCard = null;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
              ),
              child: const Text(
                'Get New Card',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _swapCardWithDeck(Card oldCard) {
    // Find which player has this card
    int playerIndex = -1;
    int cardIndex = -1;

    for (int i = 0; i < players.length; i++) {
      for (int j = 0; j < players[i].cards.length; j++) {
        if (players[i].cards[j] == oldCard) {
          playerIndex = i;
          cardIndex = j;
          break;
        }
      }
      if (playerIndex != -1) break;
    }

    if (playerIndex == -1) return; // Card not found

    // Add the old card to the court deck
    courtDeck.add(oldCard);

    // Shuffle the court deck
    courtDeck.shuffle();

    // Draw a new card from the court deck
    Card newCard = courtDeck.removeAt(0);
    newCard.isFlipped = false; // Reset the flip state

    // Replace the player's card
    players[playerIndex].cards[cardIndex] = newCard;
  }

  void _showSwapCardsDialog(int playerIndex) {
    if (courtDeck.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Not enough cards in court deck to swap'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Draw 2 cards from the court deck
    List<Card> drawnCards = [];
    drawnCards.add(courtDeck.removeAt(0));
    drawnCards.add(courtDeck.removeAt(0));

    // Shuffle to randomize the cards a bit
    courtDeck.shuffle();

    // All 4 cards: 2 original + 2 drawn
    List<Card> allFourCards = [
      players[playerIndex].cards[0],
      players[playerIndex].cards[1],
      drawnCards[0],
      drawnCards[1],
    ];

    // Track which cards are selected (indices 0-3)
    List<bool> selected = [false, false, false, false];

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setDialogState) {
            return AlertDialog(
              title:
                  Text('${players[playerIndex].name} - Choose 2 Cards to Keep'),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 350,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Display all 4 cards with selection toggle
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: List.generate(4, (index) {
                          return GestureDetector(
                            onTap: () {
                              setDialogState(() {
                                // Toggle selection
                                selected[index] = !selected[index];
                                // Ensure exactly 2 are selected
                                int selectedCount =
                                    selected.where((s) => s).length;
                                if (selectedCount > 2) {
                                  selected[index] = false;
                                }
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: selected[index]
                                      ? Colors.green
                                      : Colors.grey,
                                  width: selected[index] ? 4 : 2,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    allFourCards[index].imagePath,
                                    width: 80,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    index < 2 ? 'Original' : 'New',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: index < 2
                                          ? Colors.blue
                                          : Colors.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (selected[index])
                                    const Padding(
                                      padding: EdgeInsets.only(top: 4),
                                      child: Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                        size: 16,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Selected: ${selected.where((s) => s).length} / 2',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    // Check if exactly 2 cards are selected
                    int selectedCount = selected.where((s) => s).length;
                    if (selectedCount != 2) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select exactly 2 cards'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                      return;
                    }

                    // Get the selected cards
                    List<Card> keptCards = [];
                    List<Card> returnedCards = [];
                    for (int i = 0; i < 4; i++) {
                      if (selected[i]) {
                        keptCards.add(allFourCards[i]);
                      } else {
                        returnedCards.add(allFourCards[i]);
                      }
                    }

                    // Update player's cards
                    players[playerIndex].cards = keptCards;

                    // Return the 2 unchosen cards to court deck
                    for (Card card in returnedCards) {
                      card.isFlipped = false; // Face-down
                      courtDeck.add(card);
                    }
                    courtDeck.shuffle();

                    setState(() {
                      selectedPlayerIndex = null;
                    });
                    Navigator.of(context).pop();
                  },
                  child: const Text('Confirm'),
                ),
              ],
            );
          },
        );
      },
    );

    // Close the action menu
    setState(() {
      selectedPlayerIndex = null;
    });
  }

  void _showRulesPage(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black,
          insetPadding: const EdgeInsets.all(0),
          child: Stack(
            children: [
              // Full screen rules content
              SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  color: Colors.grey[900],
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      Center(
                        child: Text(
                          'COUP',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      _buildRulesSection('GOAL',
                          'Keep at least one face-down card. If both your cards are revealed, you are out. The last player still in the game wins.'),
                      const SizedBox(height: 20),
                      _buildRulesSection('GENERAL ACTIONS',
                          '''Income: Take 1 coin. Cannot be blocked.
Foreign Aid: Take 2 coins. Can be blocked by the Duke.
Coup: Spend 7 coins to make a player lose a card. Cannot be blocked or challenged. If you have 10 or more coins, you must Coup.'''),
                      const SizedBox(height: 20),
                      _buildRulesSection('CHARACTER ACTIONS',
                          'You may claim any character, truthfully or by bluffing. Other players may challenge or block these.'),
                      const SizedBox(height: 20),
                      _buildCharacterRules('DUKE', 'Action: Tax, take 3 coins.',
                          'Counteraction: Blocks Foreign Aid.'),
                      const SizedBox(height: 15),
                      _buildCharacterRules(
                          'ASSASSIN',
                          'Action: Assassinate, pay 3 coins to make a player lose a card.',
                          'Counteraction: None.'),
                      const SizedBox(height: 15),
                      _buildCharacterRules('CONTESSA', 'Action: None.',
                          'Counteraction: Blocks Assassination.'),
                      const SizedBox(height: 15),
                      _buildCharacterRules(
                          'CAPTAIN',
                          'Action: Steal, take 2 coins from a player.',
                          'Counteraction: Blocks Stealing.'),
                      const SizedBox(height: 15),
                      _buildCharacterRules(
                          'AMBASSADOR',
                          'Action: Exchange, swap your cards with the deck.',
                          'Counteraction: Blocks Stealing.'),
                      const SizedBox(height: 20),
                      _buildRulesSection('CHALLENGING',
                          'If a player claims a character to take an action or block something, anyone may challenge. If the claim was true, the challenger loses a card. If it was a bluff, the player who lied loses a card and their action or block fails.'),
                      const SizedBox(height: 20),
                      _buildRulesSection('LOSING CARDS',
                          'Whenever you lose a card, flip one of your cards face-up. When both cards are face-up, you are out.'),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              // Close button
              Positioned(
                top: 20,
                right: 20,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.red[700],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRulesSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildCharacterRules(
      String character, String action, String counteraction) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          character,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          action,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
        Text(
          counteraction,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
