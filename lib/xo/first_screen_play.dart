import 'package:flutter/material.dart';
import 'package:route_session1/xo/border_tile.dart';
import 'package:route_session1/xo/game_bording_args.dart';

class FirstScreenPlay extends StatefulWidget {
  static const String routeName = 'first_screen';

  FirstScreenPlay({super.key});

  @override
  State<FirstScreenPlay> createState() => _FirstScreenPlayState();
}

class _FirstScreenPlayState extends State<FirstScreenPlay> {
  List<String> bordState = ['', '', '', '', '', '', '', '', ''];
  String title = 'players 1 turn';
  // c new({super.key});
  late GameBordingArgs args;
  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)?.settings.arguments as GameBordingArgs;
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
            colors: [Color(0xFF00D2FF), Color(0xFF3A7BD5)],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(44),
                  ),
                  child: Text(
                    '${args.firstPlayer} : $player1Score  &  ${args.secondPlayer} : $player2Score',
                    textAlign: .center,
                    style: TextStyle(fontWeight: .bold, fontSize: 34),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  title,
                  textAlign: .center,
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 36,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 16),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(44),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                BordTile(
                                  imageSymbol: bordState[0],
                                  index: 0,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                Container(
                                  color: Colors.black,
                                  height: double.infinity,
                                  width: 1,
                                ),
                                BordTile(
                                  imageSymbol: bordState[1],
                                  index: 1,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                Container(
                                  color: Colors.black,
                                  height: double.infinity,
                                  width: 1,
                                ),
                                BordTile(
                                  imageSymbol: bordState[2],
                                  index: 2,
                                  onPlayerClick: OnPlayerClick,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            color: Colors.black,
                            width: double.infinity,
                            height: 1,
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                BordTile(
                                  imageSymbol: bordState[3],
                                  index: 3,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                Container(
                                  color: Colors.black,
                                  height: double.infinity,
                                  width: 1,
                                ),
                                BordTile(
                                  imageSymbol: bordState[4],
                                  index: 4,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                Container(
                                  color: Colors.black,
                                  height: double.infinity,
                                  width: 1,
                                ),
                                BordTile(
                                  imageSymbol: bordState[5],
                                  index: 5,
                                  onPlayerClick: OnPlayerClick,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            color: Colors.black,
                            width: double.infinity,
                            height: 1,
                          ),

                          Expanded(
                            child: Row(
                              children: [
                                BordTile(
                                  imageSymbol: bordState[6],
                                  index: 6,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                Container(
                                  color: Colors.black,
                                  height: double.infinity,
                                  width: 1,
                                ),
                                BordTile(
                                  imageSymbol: bordState[7],
                                  index: 7,
                                  onPlayerClick: OnPlayerClick,
                                ),
                                Container(
                                  color: Colors.black,
                                  height: double.infinity,
                                  width: 1,
                                ),
                                BordTile(
                                  imageSymbol: bordState[8],
                                  index: 8,
                                  onPlayerClick: OnPlayerClick,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //TODO player 1=>x ,player 2=>o
  int counter = 0;
  int player1Score = 0;
  int player2Score = 0;

  void OnPlayerClick(int index) {
    if (bordState[index].isNotEmpty) {
      return;
    }
    if (counter % 2 == 0) {
      title = 'player 1 turn';
      bordState[index] = args.firstPlayer;
    } else {
      title = 'players 2 turn';
      bordState[index] = args.secondPlayer;
    }
    counter++;
    if (checkWinner(args.firstPlayer)) {
      title = 'player 1 win';
      player1Score++;
      //restBoard();
      Future.delayed(Duration(seconds: 2), () => restBoard());
    } else if (checkWinner(args.secondPlayer)) {
      title = 'player 2 win';
      player2Score++;
      Future.delayed(Duration(seconds: 2), restBoard);
      //restBoard();
    } else if (counter == 9) {
      title = 'Fair';
      Future.delayed(Duration(seconds: 2), restBoard);
    }
    setState(() {});
  }

  void restBoard() {
    bordState = ['', '', '', '', '', '', '', '', ''];
    counter = 0;
    setState(() {});
  }

  bool checkWinner(String symbol) {
    // row
    for (int i = 0; i < 9; i += 3) {
      if (bordState[i] == symbol &&
          bordState[i + 1] == symbol &&
          bordState[i + 2] == symbol) {
        return true;
      }
    }
    //column
    for (int i = 0; i < 3; i++) {
      if (bordState[i] == symbol &&
          bordState[i + 3] == symbol &&
          bordState[i + 6] == symbol) {
        return true;
      }
    }
    if (bordState[0] == symbol &&
        bordState[4] == symbol &&
        bordState[8] == symbol) {
      return true;
    }
    if (bordState[2] == symbol &&
        bordState[4] == symbol &&
        bordState[6] == symbol) {
      return true;
    }
    return false;
  }
}
