
import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
final String title;
final String value;

const StatsCard({
super.key,
required this.title,
required this.value,
});

@override
Widget build(BuildContext context) {
return Expanded(
child: Container(
height: 90,
decoration: BoxDecoration(
color: Colors.white.withOpacity(
.05,
),
borderRadius:
BorderRadius.circular(
24,
),
border: Border.all(
color: Colors.white10,
),
boxShadow: [
BoxShadow(
color: Colors.black
    .withOpacity(.15),
blurRadius: 20,
spreadRadius: 2,
),
],
),
child: Column(
mainAxisAlignment:
MainAxisAlignment.center,
children: [
Text(
value,
style: const TextStyle(
color: Colors.white,
fontSize: 28,
fontWeight:
FontWeight.w800,
),
),
const SizedBox(
height: 6,
),
Text(
title,
style: const TextStyle(
color:
Colors.white54,
fontSize: 13,
fontWeight:
FontWeight.w500,
),
),
],
),
),
);
}
}

