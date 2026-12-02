import 'package:flutter/material.dart';

void main() {
  runApp(const MiCardApp());
}

class MiCardApp extends StatelessWidget {
  const MiCardApp({super.key});

  static const Color _brandOrange = Color(0xFFFF5722);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MiCard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _brandOrange),
      ),
      home: Scaffold(
        backgroundColor: _brandOrange,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'images/avatar.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Thanh Phuc',
                    style: TextStyle(
                      fontFamily: 'DisplayItalic',
                      fontSize: 38,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'FLUTTER DEVELOPER',
                    style: TextStyle(
                      fontFamily: 'SansApp',
                      color: Colors.orange.shade100,
                      fontSize: 16,
                      letterSpacing: 2.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 24,
                    width: 160,
                    child: Divider(
                      color: Colors.orange.shade100.withValues(alpha: 0.7),
                      thickness: 1,
                    ),
                  ),
                  const Card(
                    color: Colors.white,
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 28),
                    child: ListTile(
                      leading: Icon(
                        Icons.phone,
                        color: _brandOrange,
                      ),
                      title: Text(
                        '+84 912 345 678',
                        style: TextStyle(
                          fontFamily: 'SansApp',
                          color: Color(0xFFBF360C),
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const Card(
                    color: Colors.white,
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 28),
                    child: ListTile(
                      leading: Icon(
                        Icons.email,
                        color: _brandOrange,
                      ),
                      title: Text(
                        'thanhphuc.dev@example.com',
                        style: TextStyle(
                          fontFamily: 'SansApp',
                          color: Color(0xFFBF360C),
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
