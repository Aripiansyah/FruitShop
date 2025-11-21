import 'package:flutter/material.dart';

class SlideTransitionRoute extends PageRouteBuilder {
  final Widget page;
  final AxisDirection
  direction; // Menentukan arah geser (kiri, kanan, atas, bawah)

  SlideTransitionRoute({
    required this.page,
    this.direction = AxisDirection.right,
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) => page,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           Offset begin;
           // Menentukan posisi awal berdasarkan arah yang diminta
           switch (direction) {
             case AxisDirection.left:
               begin = const Offset(-1.0, 0.0); // Geser dari Kiri
               break;
             case AxisDirection.right:
               begin = const Offset(1.0, 0.0); // Geser dari Kanan (Standar)
               break;
             case AxisDirection.up:
               begin = const Offset(0.0, 1.0); // Geser dari Bawah
               break;
             case AxisDirection.down:
               begin = const Offset(0.0, -1.0); // Geser dari Atas
               break;
           }

           const Offset end = Offset.zero; // Posisi akhir (tengah layar)

           // Animasi meluncur (geser)
           final Tween<Offset> tween = Tween(begin: begin, end: end);
           final Animation<Offset> offsetAnimation = animation.drive(tween);

           return SlideTransition(position: offsetAnimation, child: child);
         },
         transitionDuration: const Duration(
           milliseconds: 400,
         ), // Durasi transisi
       );
}
