import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Star Wars Karakterleri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const KarakterEkrani(),
    );
  }
}

class KarakterEkrani extends StatefulWidget {
  const KarakterEkrani({super.key});

  @override
  State<KarakterEkrani> createState() => _KarakterEkraniState();
}

class _KarakterEkraniState extends State<KarakterEkrani> {
  List<dynamic> karakterler = [];
  List<dynamic> filtrelenmis = [];
  Map<String, dynamic>? secilen;
  Set<String> favoriler = {};
  String arama = '';

  @override
  void initState() {
    super.initState();
    verileriYukle();
  }

  Future<void> verileriYukle() async {
    final veri = await rootBundle.loadString(
      'assets/starwars_karakterler.json',
    );
    setState(() {
      karakterler = json.decode(veri);
      filtrelenmis = karakterler;
      secilen = karakterler[0];
    });
  }

  void karakterFiltrele(String deger) {
    setState(() {
      arama = deger.toLowerCase();
      filtrelenmis = karakterler
          .where((k) => k['ad'].toLowerCase().contains(arama))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Star Wars Karakterleri")),
      drawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.indigoAccent],
                ),
              ),
              child: Center(
                child: Text(
                  'KARAKTERLER',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Karakter ara...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: karakterFiltrele,
              ),
            ),
            Expanded(
              child: ListView(
                children: filtrelenmis.map((k) {
                  final ad = k['ad'];
                  final resim = k['resim'];
                  return ListTile(
                    leading: CircleAvatar(backgroundImage: AssetImage(resim)),
                    title: Text(ad),
                    trailing: IconButton(
                      icon: Icon(
                        favoriler.contains(ad) ? Icons.star : Icons.star_border,
                        color: favoriler.contains(ad) ? Colors.amber : null,
                      ),
                      onPressed: () {
                        setState(() {
                          if (favoriler.contains(ad)) {
                            favoriler.remove(ad);
                          } else {
                            favoriler.add(ad);
                          }
                        });
                      },
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      setState(() => secilen = k);
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      body: karakterler.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Ad: ${secilen!['ad']}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Divider(),
                            Text(
                              "Tür: ${secilen!['tur']}",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Cinsiyet: ${secilen!['cinsiyet']}",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Doğum Yılı: ${secilen!['dogum_yili']}",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Gezegen: ${secilen!['gezegen']}",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Göz Rengi: ${secilen!['göz_rengi']}",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Saç Rengi: ${secilen!['saç_rengi']}",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Boy: ${secilen!['boy']} cm",
                              style: const TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Kilo: ${secilen!['kilo']} kg",
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16, right: 16),
                    child: secilen != null
                        ? Image.asset(
                            secilen!['resim'],
                            fit: BoxFit.contain,
                            height: MediaQuery.of(context).size.height * 0.8,
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
    );
  }
}
