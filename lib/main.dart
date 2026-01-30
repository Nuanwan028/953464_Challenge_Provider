import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_model.dart';
import 'favorite_model.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => FavoriteModel(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FavScreen());
  }
}

class FavScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorite List"), centerTitle: true),
      body: Consumer<FavoriteModel>(
        builder: (context, item, child) {
          return ListView.builder(
            itemCount: 13,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text("Item #$index"),
                trailing: IconButton(
                  icon: Icon(
                    item.isFavorite(index)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: item.isFavorite(index) ? Colors.red : null,
                  ),
                  onPressed: () {
                    item.toggleFavorite(index);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// class CounterScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Reactive Counter')),
//       body: Consumer<CounterModel>(
//         builder: (context, counter, child) {
//           return Center(child: Text("Count: ${counter.count}", style: TextStyle(fontSize: 32)));
//         },
//       ),
//       floatingActionButton: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           FloatingActionButton(onPressed: () => increment(context), child: Icon(Icons.add)),
//           SizedBox(height: 10),
//           FloatingActionButton(onPressed: () => reset(context), child: Icon(Icons.refresh)),
//         ],
//       ),
//     );
//   }

//   void increment(context) {
//     final counter = Provider.of<CounterModel>(context, listen: false);
//     counter.increment();
//   }

//   void reset(context) {
//     final counter = Provider.of<CounterModel>(context, listen: false);
//     counter.reset();
//   }
// }
