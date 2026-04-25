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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView( // 让页面可以滚动，防止溢出
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ================== 个人中心标题 ==================
            const Text(
              "个人中心",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // ================== 简介盒子 ==================
            Container(
              width: 300,
              height: 100,
              color: Colors.green[100],
              child: const Center(child: Text("简介区域", style: TextStyle(fontSize: 22))),
            ),
            const SizedBox(height: 20),

            // ================== 原来的计数功能 ==================
            const Text(
              'HELLO WORLD! You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            // ================== 三个横排按钮 ==================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {}, child: const Text("按钮1")),
                ElevatedButton(onPressed: () {}, child: const Text("按钮2")),
                ElevatedButton(onPressed: () {}, child: const Text("按钮3")),
              ],
            ),
            const SizedBox(height: 30),

            // ================== 简单菜单（融合进来） ==================
            _menuItem(
              icon: Icons.home,
              title: "首页",
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _menuItem(
              icon: Icons.person,
              title: "个人中心",
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _menuItem(
              icon: Icons.settings,
              title: "系统设置",
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            _menuItem(
              icon: Icons.info,
              title: "关于我们",
              color: Colors.grey,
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

  // ================== 菜单组件（封装） ==================
  Widget _menuItem({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          )
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          Icon(icon, color: color, size: 35),
          const SizedBox(width: 20),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
