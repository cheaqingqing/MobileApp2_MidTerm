import 'package:flutter/material.dart';
import 'package:mid_term/state_module/count_app.dart';
import 'package:mid_term/state_module/counter_logic.dart';
import 'package:mid_term/state_module/grid_style_logic.dart';
import 'package:mid_term/state_module/theme_logic.dart';
import 'package:provider/provider.dart';

Widget stateProvider() {
  return MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => CounterLogic()),
    ChangeNotifierProvider(create: (context) => ThemeLogic()),
    ChangeNotifierProvider(create: (context) => GridstyleLogic())
  ],
  child: CountApp(),);
}