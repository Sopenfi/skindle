import 'package:flutter/material.dart';
Color c1 = const Color(0xFFE38617);
Color c2 =  const Color(0xFF1E202F);
class MapdleButton extends StatelessWidget {
  final String title;
  const MapdleButton(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
    width: 200,
    height: 40,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: c2, borderRadius: BorderRadius.circular(10),),
      child: ElevatedButton(
        
        child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: c1,),),
        onPressed: (){
          Navigator.pushNamed(context, '/homepage');
        },
      
      )
    );

  }
}