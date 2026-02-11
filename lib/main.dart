import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: Example3dot32());
  }
}

class Example3dot38 extends StatelessWidget {
  const Example3dot38({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center, // NOTE: 3.38
          children: [
            IconButton(
              onPressed: () {},
              // NOTE: 3.38
              icon: Badge.count(
                count: 100,
                maxCount: 99,
                child: Icon(
                  Icons.notifications,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Example3dot35 extends StatelessWidget {
  const Example3dot35({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // NOTE: 3.35
        child: CupertinoExpansionTile(
          title: Text('Expansion Tile'),
          transitionMode: .scroll,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text('Hello World'),
            ],
          ),
        ),
      ),
    );
  }
}

class Example3dot32 extends StatelessWidget {
  const Example3dot32({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            // NOTE: 3.32
            MenuAnchor(
              menuChildren: <Widget>[
                MenuItemButton(
                  onPressed: () {},
                  child: Text('Label 1'),
                ),
                SubmenuButton(
                  menuChildren: <Widget>[
                    MenuItemButton(
                      onPressed: () {},
                      child: Text('Label 2.1'),
                    ),
                    SubmenuButton(
                      menuChildren: <Widget>[
                        MenuItemButton(
                          onPressed: () {},
                          child: Text('Label 2.2.1'),
                        ),
                        MenuItemButton(
                          onPressed: () {},
                          child: Text('Label 2.2.2'),
                        ),
                      ],
                      child: const Text('Label 2.2'),
                    ),
                  ],
                  child: const Text('Label 2'),
                ),
              ],
              builder: (BuildContext context, MenuController controller, Widget? child) {
                return InkWell(
                  onTap: () {
                    if (controller.isOpen) {
                      controller.close();
                      return;
                    }

                    controller.open();
                  },
                  child: Text('Trigger'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
