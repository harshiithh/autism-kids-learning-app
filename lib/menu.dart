import 'package:flutter/material.dart';
import 'colors.dart';
import 'count.dart';
import 'matching.dart';
import 'find.dart';
import 'daily.dart';
class Menu extends StatefulWidget {
  const Menu({Key? key}) : super(key: key);
  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 600,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background.png"),
            fit: BoxFit.fill
          )
        ),
        // color: Colors.red,
         child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Welcome Kiddoo !!!",style: TextStyle(fontSize: 25,color: Colors.white),),
              Image.asset(
                "assets/hi.gif",
                height: 150,
                width: 150,
              ),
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
                child: const Text("Play Games and Have Fun",
                  style: TextStyle(fontSize: 25,color: Colors.white,
                    ),textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 50),
                    backgroundColor: Colors.purple,
                ),
                  onPressed: ()=>{
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const Matching()))
                  },
                  child: const Text("Matching",style: TextStyle(fontSize: 22),)
              ),
              const SizedBox(height: 10,),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50),
                  backgroundColor: Colors.pink),
                  onPressed: ()=>{
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const ColorsMatch()))
                  },
                  child: const Text("Colors",style: TextStyle(fontSize: 22),)
              ),
              const SizedBox(height: 10,),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50),
                  backgroundColor: Colors.yellowAccent),
                  onPressed: ()=>{
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const DragImage()))
                  },
                  child: const Text("Guess the shape",
                    style: TextStyle(color: Colors.black,fontSize: 22),)
              ),
              const SizedBox(height: 10,),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50)),
                  onPressed: ()=>{
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const Find()))
                  },
                  child: const Text("Reach the count",
                    style: TextStyle(fontSize:22 ),)
              ),
              const SizedBox(height: 10,),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50),
                  backgroundColor: Colors.red),
                  onPressed: ()=>{
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const Daily()))
                  },
                  child: const Text("Daily Routine",
                    style: TextStyle(fontSize: 22),
                  )
              ),
            ],
          )
      ),
    );
  }
}