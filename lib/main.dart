import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Reminder App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 26, 108, 231)),
          useMaterial3: true,
        ),
        home: MyHomePage(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {
  int totalWaterDrank = 0;

  void addWater(int ml) {
    totalWaterDrank += ml;
    notifyListeners();
  }

  void resetWater() {
    totalWaterDrank = 0;
    notifyListeners();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (selectedIndex) {
      case 0:
        page = const WaterTracking();
        break;
      case 1:
        page = const StatisticsPage();
        break;
      default:
        throw UnimplementedError('no widget for $selectedIndex');
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                child: NavigationRail(
                  extended: constraints.maxWidth >= 600,
                  destinations: [
                    NavigationRailDestination(
                      icon: Icon(Icons.water_drop_sharp),
                      label: Text('Water Tracking'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.stacked_bar_chart),
                      label: Text('Statistics'),
                    ),
                  ],
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (value) {
                    setState(() {
                      selectedIndex = value;
                    });
                  },
                ),
              ),
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: page,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class WaterTracking extends StatelessWidget {
  const WaterTracking({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Total amount of water drank today: ${appState.totalWaterDrank} ml",
          style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20,),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  appState.addWater(250);
                },
                label: Text('Next cup of water (250ml) drank!'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  appState.addWater(200);
                },
                child: Text('Next glass of water (200ml) drank!'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: (){
                  appState.resetWater();
                },
                child: Text("Reset water amount."))
            ],
          ),
        ],
      ),
     );
  }
}


class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<MyAppState>();

    return Center(
      child: Text(
        appState.totalWaterDrank > 0
            ? 'You drank ${appState.totalWaterDrank} ml today!'
            : 'No statistics yet.',
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );

}
}