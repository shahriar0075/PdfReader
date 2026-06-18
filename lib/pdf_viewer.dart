import 'dart:io';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import "package:http/http.dart" as http;

class PdfViewer extends StatefulWidget {
  final String url;
  const PdfViewer({super.key, required this.url});

  @override
  State<PdfViewer> createState() => _PdfViewerState();
}

class _PdfViewerState extends State<PdfViewer> {
  String ? localFIlePath;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadPDF();
  }
  @override

  Future<void>loadPDF() async{
    final response = await http.get(Uri.parse(widget.url));
    final directory = await getApplicationCacheDirectory();
    final file = File('${directory.path}/temp.pdf');
    await file.writeAsBytes(response.bodyBytes);

    setState(() {
      localFIlePath=file.path;
    });
  }
  @override
  Widget build(BuildContext context) {
    return PDFView(
      filePath: localFIlePath,
    );
  }
}
