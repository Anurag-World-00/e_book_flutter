import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';
import 'package:http/http.dart' as http;

class NetworkPDFScreen extends StatefulWidget {
  final String url;
  NetworkPDFScreen({required this.url});

  @override
  _NetworkPDFScreenState createState() => _NetworkPDFScreenState();
}

class _NetworkPDFScreenState extends State<NetworkPDFScreen> {
  late PdfControllerPinch controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadNetworkPdf();
  }

  void loadNetworkPdf() async {
    final response = await http.get(Uri.parse(widget.url));
    if (response.statusCode == 200) {
      final bytes = response.bodyBytes;

      // Pass the Future directly
      controller = PdfControllerPinch(
        document: PdfDocument.openData(bytes),
      );

      setState(() {
        isLoading = false;
      });
    } else {
      throw Exception('Failed to load PDF');
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PDF Viewer')),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : PdfViewPinch(controller: controller),
    );
  }
}
