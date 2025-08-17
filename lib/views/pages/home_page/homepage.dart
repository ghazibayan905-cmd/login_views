import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [Text("نظرة عامة عن النتيجة"), Icon(Icons.add)]),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              width: 400,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.blue,
              ),
              child: Align(
                alignment: AlignmentDirectional.topEnd,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Row(
                          children: [Text("السلة"), Icon(Icons.card_travel)],
                        ),
                      ),
                    ),
                    SizedBox(width: 200),
                    Text("منتجاتنا المميزة"),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: const Color.fromARGB(255, 172, 211, 243),
                  ),
                ),
                Positioned(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: const Color.fromARGB(255, 240, 242, 245),
                        ),
                        child: Column(
                          children: [
                            Align(
                              alignment: AlignmentDirectional.topEnd,
                              child: Container(
                                margin: EdgeInsets.all(20),
                                height: 50,
                                width: 20,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                            ),
                            Icon(Icons.phone),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text("هاتف ذكي"),
                      ),
                      Text("1200"),
                      ElevatedButton(
                        onPressed: () {},
                        child: Row(children: [Text("add to cart")]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Spacer(),
            Text("mdkdmk"),
          ],
        ),
      ),
    );
  }
}
