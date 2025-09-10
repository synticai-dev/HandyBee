import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:http/http.dart' as http;

class FilePreviewWidget extends StatefulWidget {
  final String filePath; // local path (pdf, image, video)
  final String fileName;
  final int fileSizeKb;

  FilePreviewWidget({super.key, required this.filePath, required this.fileName, required this.fileSizeKb});

  @override
  State<FilePreviewWidget> createState() => _FilePreviewWidgetState();
}

class _FilePreviewWidgetState extends State<FilePreviewWidget> {
  String getFileExtension(String url) {
    Uri uri = Uri.parse(url);
    String path = uri.path; // this will give you ".../filename.pdf"
    return path.split('.').last.toLowerCase();
  }

  String? fileExtension;

  @override
  void initState() {
    fileExtension = getFileExtension(widget.filePath);

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    Widget fileWidget;

    if (fileExtension == "pdf") {
      fileWidget = GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: widget.filePath)));
        },
        child: Container(
          width: size.width,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                child: const Text(
                  "PDF",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.fileName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("${widget.fileSizeKb} Kb PDF", style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } else if (["jpg", "png", "jpeg"].contains(fileExtension)) {
      fileWidget = Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(widget.filePath, fit: BoxFit.cover),
        ),
      );
    } else if (["mp4", "mov"].contains(fileExtension)) {
      fileWidget = _VideoPlayerWidget(videoPath: widget.filePath);
    } else {
      fileWidget = GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: widget.filePath)));
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                child: const Text(
                  "PDF",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.fileName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("${widget.fileSizeKb} Kb PDF", style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(padding: const EdgeInsets.all(12.0), child: fileWidget);
  }
}

class _VideoPlayerWidget extends StatefulWidget {
  final String videoPath;
  const _VideoPlayerWidget({required this.videoPath});

  @override
  State<_VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<_VideoPlayerWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoPath))
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.value.isPlaying ? _controller.pause() : _controller.play();
        setState(() {});
      },
      child: _controller.value.isInitialized
          ? AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  VideoPlayer(_controller),
                  if (!_controller.value.isPlaying) const Icon(Icons.play_circle_fill, size: 50, color: Colors.white),
                ],
              ),
            )
          : const SizedBox(height: 150, child: Center(child: CircularProgressIndicator())),
    );
  }
}

class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  const PdfViewerScreen({required this.pdfUrl});

  @override
  _PdfViewerScreenState createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  String? localPath;

  @override
  void initState() {
    super.initState();
    downloadPdf();
  }

  Future<void> downloadPdf() async {
    final response = await http.get(Uri.parse(widget.pdfUrl));
    final dir = await getTemporaryDirectory();
    final file = File("${dir.path}/temp.pdf");
    await file.writeAsBytes(response.bodyBytes);
    setState(() => localPath = file.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PDF Viewer")),
      body: localPath != null ? PDFView(filePath: localPath!) : Center(child: CircularProgressIndicator()),
    );
  }
}
