import 'dart:io';
import 'package:syncfusion_flutter_pdf/pdf.dart';

/// Service for extracting plain text from PDF files.
class OcrService {
  /// Extracts text across all pages of the PDF at [path].
  Future<String> extractTextFromPdf(String path) async {
    try {
      final file = File(path);
      if (!await file.exists()) {
        return 'Error: PDF file not found at path.';
      }

      final bytes = await file.readAsBytes();
      final document = PdfDocument(inputBytes: bytes);
      final allText = StringBuffer();

      for (int i = 0; i < document.pages.count; i++) {
        final extractor = PdfTextExtractor(document);
        final pageText = extractor.extractText(
          startPageIndex: i,
          endPageIndex: i,
        );

        if (pageText.isNotEmpty) {
          allText.writeln(pageText);
          allText.writeln('\n--- Page ${i + 1} End ---\n');
        }
      }

      document.dispose();

      final result = allText.toString().trim();
      if (result.isEmpty) {
        return 'No text found in PDF. It might be an image-based PDF that requires OCR.';
      }

      return result;
    } catch (e) {
      return 'Error extracting text: $e';
    }
  }
}
