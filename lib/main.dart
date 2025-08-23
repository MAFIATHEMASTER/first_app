import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      debugShowCheckedModeBanner: false,
      home: MyWidget()
    );
  }
}
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    
    List<String> listProduct = ['Apple','Samsung','Oppo','Blackberry'];
    return Scaffold(
      appBar: AppBar(
        title: Text('First Time App'),
        backgroundColor: Colors.blue,
        ),
        
        body: ListView.separated(
          itemCount: listProduct.length,
          itemBuilder: (context, index){
            return ListTile(
              leading: Text('$index'),
              title: Text(listProduct[index]),
              subtitle: Text('lorenloem....'),
              trailing: Icon(Icons.edit),
            );
           }, separatorBuilder: (BuildContext context, int index) { 
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 5),
              height: 5,
              width: double.infinity,
              color: Colors.blueAccent,
            );
            },
        ),);
        // body: ListView.builder(
        //   itemCount: 20 ,
        //   itemBuilder: (context, index){
        //     return Container(
        //       height: 200,
        //       width: double.infinity,
        //       color: Colors.redAccent,
        //       child: Text('Item$index'),
        //     );
        //   }
        // ));

        // body: ListView(
        //   children: [         
        //     Container(
        //           height: 400,
        //           width: double.infinity,
        //           color: Colors.redAccent,
        //           child: Text('Item1'),
        //     ),
        //     Container(
        //           height: 100,
        //           width: double.infinity,
        //           color: Colors.greenAccent,
        //           child: Text('Item2'),
        //     ),
        //     Container(
        //           height: 200,
        //           width: double.infinity,
        //           color: Colors.blueAccent,
        //           child: Text('Item3'),
        //     ),
        //   ],
        // ),

      // body : Center(
      //       child: Column(
      //         children: [
      //           Container(
      //             height: 200,
      //             width: double.infinity,
      //             color: Colors.redAccent,
      //             child: Text('Item1'),
      //           )
      //         ],
      //       ),
      // )






      // body: Column(
      //   children: [
      //     SizedBox(height: 20 ),
      //     Row(children: [
      //       SizedBox(width: 20 ),
      //       Container(width: 100,height: 100,color: Colors.redAccent,),
      //       SizedBox(width: 20 ),
      //       Container(width: 100,height: 100,color: Colors.greenAccent,),
      //       SizedBox(width: 20 ),
      //       Container(width: 100,height: 100,color: Colors.blue,),
      //     ],),
      //     SizedBox(height: 20 ),
      //     Row(children: [
      //       SizedBox(height: 20 ),
      //       Expanded(
      //         flex: 1, child: Container(width: 100,height: 100,color: Colors.yellowAccent,),
      //       ),
      //       SizedBox(width: 20 ),
      //       Expanded(
      //         flex: 2, child: Container(width: 100,height: 100,color: Colors.purpleAccent,),
      //       ),
      //     ],)

      //   ],),
      







      // body: Center(
      //   child: Container(
      //     height: 250,
      //     width: 250,
      //     color: Colors.blueAccent,
      //   child: Center(
      //     child:  Text("Hello Yanakorn Boonsom 650710538", style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),
      //      textAlign: TextAlign.center,         
      //       ),
      //     ),
      //   ),
      // ),




    
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
