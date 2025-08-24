import 'package:flutter/material.dart';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
class Find extends StatefulWidget {
  const Find({Key? key}) : super(key: key);

  @override
  State<Find> createState() => _FindState();
}

class _FindState extends State<Find> {
  final plyr = AudioPlayer();
  static Random random = Random();
  static int initialNumber = random.nextInt(10);
  int ctr=random.nextInt(15)==initialNumber?random.nextInt(15):random.nextInt(15);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reach the number"),backgroundColor: Colors.blueAccent,),
      body: Container(
        width: 500,
        // color: Colors.black45,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/math.jpg"),
                fit: BoxFit.fill
            )
        ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40,),
            Container(
              alignment: Alignment.center,
              height: 55,
              width: 300,
              // color: Colors.purple,
              decoration: BoxDecoration(
                  color: Colors.lightGreen,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Text("$initialNumber",
                style: const TextStyle(fontSize: 25,color: Colors.white,
                ),textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 25,),
            Container(
              alignment: Alignment.center,
              height: 55,
              width: 300,
              // color: Colors.purple,
              decoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Text("$ctr",
                style: const TextStyle(fontSize: 25,color: Colors.white,
                ),textAlign: TextAlign.center,
              ),
            ),
            // Text("$ctr"),
            const SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                onPressed: () {
                  setState(() {
                    ctr++;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                shape: const CircleBorder(), //<-- SEE HERE
                padding: const EdgeInsets.all(8),
                ),
                  child: Icon( //<-- SEE HERE
                      Icons.add,
                      color: Colors.black,
                      size: 40,
                  ),
                ),
                const SizedBox(width: 20,),
                ElevatedButton(
                onPressed: () {
                  setState(() {
                    ctr--;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                shape: const CircleBorder(), //<-- SEE HERE
                padding: const EdgeInsets.all(8),
                ),
                  child: Icon( //<-- SEE HERE
                      Icons.remove,
                      color: Colors.black,
                      size: 40,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            ctr==initialNumber?Image.asset("assets/cheer.gif"):
           Image.asset("assets/tryagain.gif",height: 300,),
            const SizedBox(height: 10,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                minimumSize: const Size(150, 50)
              ),
                onPressed: (){
              setState(() {
                initialNumber = random.nextInt(10);
                ctr = random.nextInt(15)==initialNumber?random.nextInt(15):random.nextInt(15);
              });
            }, child: const Text("Play Again",style: TextStyle(fontSize: 25),))
          ],
        ),
      ),
    );
  }
}
