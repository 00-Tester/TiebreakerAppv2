import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/decision_service.dart';
import 'screen/home_screen.dart';

void main() => runApp(const Tiebreaker());
class Tiebraeker extends StatelessWidget {
  const Tiebreaker({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Implement Build

    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => Decision_Service()),
        ],
      child: MaterialApp(
        title: 'Tiebreaker',
        theme: ThemeData(colorSchemeSeed: Colors.deepPurple),
        home: const HomeScreen();
      )
    )
  }
}