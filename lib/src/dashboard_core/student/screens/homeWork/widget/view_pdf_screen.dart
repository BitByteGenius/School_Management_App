import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

class ViewPdfScreen extends StatefulWidget {
  final String url;

  const ViewPdfScreen({
    super.key,
    required this.url,
  });

  @override
  State<ViewPdfScreen> createState() =>
      _ViewPdfScreenState();
}

class _ViewPdfScreenState
    extends State<ViewPdfScreen> {

  String localPath = "";

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadPdf();
  }

  Future<void> loadPdf() async {
    try {
      final dir =
          await getTemporaryDirectory();

      final file =
          File("${dir.path}/temp.pdf");

      await Dio().download(
        widget.url,
        file.path,
      );

      localPath = file.path;
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PDF Viewer"),
      ),

      body: isLoading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : PDFView(
              filePath: localPath,
            ),
    );
  }
}