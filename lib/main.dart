import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyCricketScore());
}

class MyCricketScore extends StatelessWidget {
  const MyCricketScore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ScorePage(), debugShowCheckedModeBanner: false);
  }
}

class ScorePage extends StatefulWidget {
  const ScorePage({super.key});

  @override
  State<ScorePage> createState() => _ScorePageState();
}

class _ScorePageState extends State<ScorePage> {
  final firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Score"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Card(
            elevation: 5,
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                stream: firestore
                    .collection('crickets')
                    .doc('VTjZud0F8QGjcMz7dfXO')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return const Text("Something went wrong");
                  }

                  if (!snapshot.hasData || !snapshot.data!.exists) {
                    return const Text("No data available");
                  }

                  final doc = snapshot.data!.data();

                  return Column(
                    children: [
                      Text(
                        doc?['country'] ?? 'Unknown',
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            doc?['runs']?.toString() ?? '0',
                            style: const TextStyle(fontSize: 50),
                          ),
                          const Text("/", style: TextStyle(fontSize: 50)),
                          Text(
                            doc?['wickets']?.toString() ?? '0',
                            style: const TextStyle(fontSize: 50),
                          ),
                        ],
                      ),
                      Text(
                        "Overs: ${doc?['overs'] ?? '0'}",
                        style: const TextStyle(fontSize: 20),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Batting: ",
                            style: TextStyle(fontSize: 20, color: Colors.green),
                          ),
                          Text(
                            doc?['active'] ?? 'Unknown',
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
