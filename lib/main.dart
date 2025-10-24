import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: TicTacToe(),
    );
  }
}

class TicTacToe extends StatefulWidget {
  @override
  _TicTacToeState createState() => _TicTacToeState();
}

class _TicTacToeState extends State<TicTacToe> {
  // 9 cells on the game board, initially empty
  List<String> board = ['', '', '', '', '', '', '', '', ''];
  String currentPlayer = 'X';
  String winner = '';
  bool gameOver = false;

  // Check for a winner
  bool checkWinner() {
    List<List<int>> winningCombinations = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Horizontal
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Vertical
      [0, 4, 8], [2, 4, 6]             // Diagonal
    ];

    for (var combination in winningCombinations) {
      if (board[combination[0]] == board[combination[1]] &&
          board[combination[1]] == board[combination[2]] &&
          board[combination[0]] != '') {
        setState(() {
          winner = board[combination[0]];
          gameOver = true;
        });
        return true;
      }
    }

    // Check for a draw
    if (!board.contains('') && winner == '') {
      setState(() {
        winner = 'Draw';
        gameOver = true;
      });
    }

    return false;
  }

  // Player's move
  void playMove(int index) {
    if (board[index] == '' && !gameOver) {
      setState(() {
        board[index] = currentPlayer;
        if (!checkWinner()) {
          currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
        }
      });
    }
  }

  // Reset the game
  void resetGame() {
    setState(() {
      board = ['', '', '', '', '', '', '', '', ''];
      currentPlayer = 'X';
      winner = '';
      gameOver = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tic Tac Toe'),
      ),
      body: SingleChildScrollView( // Wrapper for scrolling
        child: Padding(
          padding: const EdgeInsets.all(8.0), // Reduced padding
          child: Column(
            children: [
              // Title with the current player
              Text(
                'Turn: $currentPlayer',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), // Reduced font size
              ),
              SizedBox(height: 16), // Reduced space between elements

              // Game board
              GridView.builder(
                itemCount: 9,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columns
                  childAspectRatio: 0.9, // Reduce cells horizontally
                ),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => playMove(index),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black.withOpacity(0.5), width: 1), // Reduced border thickness and opacity
                      ),
                      child: Center(
                        child: Text(
                          board[index],
                          style: TextStyle(
                            fontSize: 28, // Reduced font size
                            fontWeight: FontWeight.bold,
                            color: board[index] == 'X' ? Colors.blue : Colors.red,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              // If the game is over, show the winner and reset button
              if (gameOver)
                Padding(
                  padding: const EdgeInsets.all(16.0), // Reduced padding
                  child: Column(
                    children: [
                      Text(
                        winner == 'Draw' ? 'Draw!' : 'Winner: $winner!',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), // Reduced font size
                      ),
                      SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: resetGame,
                        child: Text('Restart Game', style: TextStyle(fontSize: 16)), // Reduced button text size
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
