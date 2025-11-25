import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QRCodePage extends StatelessWidget {
  final String username;
  const QRCodePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pretty QR Code"),
        backgroundColor: Colors.black87,
      ),
      body: Center(
        child: PrettyQr(
          data: "http://10.6.9.168:3000/qr/topup?username=$username",
          size: 250,
          errorCorrectLevel: QrErrorCorrectLevel.M,
          roundEdges: true, 
          elementColor: Color.fromARGB(255, 3, 1, 3),
          typeNumber: 4,
        ),
      ),
    );
  }
}