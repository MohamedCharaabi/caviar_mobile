import 'package:flutter/material.dart';

List<BoxShadow> fixedShadow(Color color) => [
      BoxShadow(
        color: color, //?? const Color(0x3F000000),
        blurRadius: 4,
        offset: const Offset(0, 4),
      )
    ];
