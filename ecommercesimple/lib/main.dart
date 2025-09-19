import 'package:ecommercesimple/data_banner.dart';
import 'package:ecommercesimple/data_card_product.dart';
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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyWidget(),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Nama Toko", style: TextStyle(fontSize: 25)),
              Icon(Icons.card_travel_outlined),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Promo Hari Ini",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  DataBanner(dataTextBanner: 'Diskon Sampai 50%'),
                  DataBanner(dataTextBanner: 'Barang Baru'),
                  DataBanner(dataTextBanner: 'Diskon Kartu Debit'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 20),
              child: Text(
                "Semua Product",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              children: [
                //ini adalah kolom kiri
                Column(
                  children: [
                    DataCardProduct(),
                    DataCardProduct(),
                    DataCardProduct(),
                  ],
                ),

                //ini adalah kolom kanan
                Column(
                  children: [
                    DataCardProduct(),
                    DataCardProduct(),
                    DataCardProduct(),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
