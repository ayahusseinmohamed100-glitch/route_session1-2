import 'package:flutter/material.dart';
import 'package:route_session1/xo/first_screen_play.dart';
import 'package:route_session1/xo/game_bording_args.dart';
import 'package:route_session1/xo/player_choose.dart';

class GameBordingScreen extends StatelessWidget {
  static const String routeName = 'game_screen';
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Image.network(
            'https://cdn.pixabay.com/photo/2019/04/15/11/17/blackboard-4129063_1280.jpg',
            fit: BoxFit.fill,
            width: double.infinity,
            height: double.infinity,
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: Column(
              mainAxisAlignment: .end,
              children: [
                Text(
                  'Pick Who Goes The Pick ?',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: .bold,
                    color: Colors.white,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              FirstScreenPlay.routeName,
                              arguments: GameBordingArgs(
                                firstPlayer: 'x',
                                secondPlayer: 'o',
                              ),
                            );
                          },
                          child: PlayerChoose(
                            imagePath: 'https://static.vecteezy.com/system/resources/previews/077/486/399/large_2x/black-letter-x-bold-three-dimensional-style-isolated-on-transparent-background-modern-design-simple-and-clean-suitable-for-graphic-design-digital-art-or-typography-projects-png.png',
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              FirstScreenPlay.routeName,
                              arguments: GameBordingArgs(
                                firstPlayer: 'o',
                                secondPlayer: 'x',
                              ),
                            );
                          },
                          child: PlayerChoose(
                            imagePath: 'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/4f2ebe70-e985-4153-a84c-40ba37e664dd/d9o5g59-5b057f8f-bd4a-4ccf-b61d-4405b6cc37ca.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiJcL2ZcLzRmMmViZTcwLWU5ODUtNDE1My1hODRjLTQwYmEzN2U2NjRkZFwvZDlvNWc1OS01YjA1N2Y4Zi1iZDRhLTRjY2YtYjYxZC00NDA1YjZjYzM3Y2EuanBnIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.5zi_jbVGurU873XsitOpXrxImWkkubsN3-sWckA20Fg',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/*

Container(
      decoration: BoxDecoration(
        //TODO link of the image
        image: DecorationImage(image: NetworkImage(''), fit: BoxFit.fill),
      ),
      child: Scaffold(backgroundColor: Colors.transparent),
    );
    
    
    
    
    
    ooooo   https://tse1.mm.bing.net/th/id/OIP.yOHyIO1JIFKZUK_9NYwW4gHaHa?r=0&w=600&h=600&rs=1&pid=ImgDetMain&o=7&rm=3
    
    
    
    xxxxx      https://static.vecteezy.com/system/resources/previews/077/486/399/large_2x/black-letter-x-bold-three-dimensional-style-isolated-on-transparent-background-modern-design-simple-and-clean-suitable-for-graphic-design-digital-art-or-typography-projects-png.png  */
