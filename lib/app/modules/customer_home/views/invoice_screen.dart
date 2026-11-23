import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import '../../../data/models/invoice_model.dart';
import '../../../data/providers/customer_provider.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key, required this.id});
  final String id;

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  bool isLoading = true;
  InvoiceModel invoiceModel = InvoiceModel();
  late pw.Document pdf = pw.Document();
  // @override
  // void initState() {
  //   super.initState();
  //   getUserShopList();
  // }

  Future<void> getUserShopList() async {
    try {
      var getResponse = await CustomerProvider().getInvoiceData(widget.id);
      if (getResponse != null) {
        invoiceModel = getResponse;
        generateInvoice();
      }
    } catch (e) {
      print(e.toString());
    }

    isLoading = false;
    setState(() {});
  }



  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      pdf = pw.Document();
      getUserShopList();
    });
  }
  Future<Uint8List> loadImageFromAssets(String path) async {
    final ByteData data = await rootBundle.load(path);
    return data.buffer.asUint8List();
  }
  // Method to generate the invoice PDF
  void generateInvoice()async {
    final Uint8List imageBytes = await loadImageFromAssets('assets/logo.png');

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          buildBackground: (context) {
            return pw.FullPage(
              ignoreMargins: true,
              child: pw.Container(
                color: PdfColors.white,
              ),
            );
          },
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Image(
                pw.MemoryImage(imageBytes),
                width: 100,
                height: 100,
              ),

              pw.SizedBox(height: 10),
              pw.Center(
                child:
                    pw.Text('Bill Payment Receipt', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 20),
              pw.Container(
                  padding: const pw.EdgeInsets.all(16),
                  decoration: pw.BoxDecoration(
                      borderRadius: pw.BorderRadius.circular(10), border: pw.Border.all(color: PdfColors.black)),
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      mainAxisSize: pw.MainAxisSize.min,
                      children: [
                        pw.Center(
                            child: pw.Text('Shop Details',
                                style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold))),
                        pw.SizedBox(height: 10),
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 40),
                          child: pw.Divider(),
                        ),
                        pw.SizedBox(height: 10),
                        //pw.Text('Shop Name: ${invoiceModel.shop?.shopName ?? ""}'),
                        pw.Text('Shop Number: ${invoiceModel.shop?.shopNumber ?? ""}'),
                        pw.Text('Market Name: ${invoiceModel.shop?.marketName ?? ""}'),
                        pw.Text('Market Address: ${invoiceModel.shop?.marketAddress ?? ""}'),
                        pw.Text('Floor No: ${invoiceModel.shop?.shopFloor ?? ""}'),
                      ])),
              pw.SizedBox(height: 10),
              pw.Container(
                  padding: const pw.EdgeInsets.all(16),
                  decoration: pw.BoxDecoration(
                      borderRadius: pw.BorderRadius.circular(10), border: pw.Border.all(color: PdfColors.brown200)),
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      mainAxisSize: pw.MainAxisSize.min,
                      children: [
                        pw.Center(
                          child: pw.Text('Rent Details',
                              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 40),
                          child: pw.Divider(),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Text('Rent Month: ${invoiceModel.rentMonth ?? ""} ${invoiceModel.rentYear ?? ""}'),
                        pw.Text('Rent Amount: ${invoiceModel.amount ?? ""} TK'),
                        pw.Text('IT Charge: ${invoiceModel.itCharge ?? ""} TK'),
                        pw.Text('VAT: ${invoiceModel.vatAmount ?? ""} TK'),
                        pw.Text('Nagad Fee: ${invoiceModel.nagadFee ?? ""} TK'),
                      ])),
              pw.SizedBox(height: 10),
              pw.Container(
                  padding: const pw.EdgeInsets.all(16),
                  decoration: pw.BoxDecoration(
                      borderRadius: pw.BorderRadius.circular(10), border: pw.Border.all(color: PdfColors.black)),
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      mainAxisSize: pw.MainAxisSize.min,
                      children: [
                        pw.Center(
                          child: pw.Text('Payment Details',
                              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 40),
                          child: pw.Divider(),
                        ),
                        pw.SizedBox(height: 10),
                        pw.Text('Payment Method: ${invoiceModel.paymentDetails?.paymentMethod ?? ""}'),
                        pw.Text('Payment Date: ${invoiceModel.paymentDetails?.date ?? ""}'),
                        pw.Text('Total Payment: ${invoiceModel.paymentDetails?.amount ?? ""} TK'),
                        pw.SizedBox(height: 20),
                        pw.Text('Payment Status: ${invoiceModel.status ?? ""}',
                            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                      ])),
            ],
          );
        },
      ),
    );
  }

  Future<void> savePDFToLocalDisk() async {
    try {
      if (await Permission.storage.request().isGranted) {
        Directory? directory;
        if (Platform.isAndroid) {
          directory = await getExternalStorageDirectory(); // Get external storage
          directory = Directory("/storage/emulated/0/Download");
        } else if (Platform.isIOS) {
          directory = await getApplicationDocumentsDirectory();
        }

        // Build the file path to save the PDF
        final filePath = "${directory!.path}/invoice_${widget.id}.pdf";

        final file = File(filePath);
        await file.writeAsBytes(await pdf.save());

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("PDF saved at $filePath")),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Storage permission denied.")),
        );
      }
    } catch (e) {
      print("Error saving PDF: $e");
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to save PDF.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Invoice"),
        centerTitle: true,
        leading: IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.arrow_back_ios)),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: [
                Expanded(
                  child: PdfPreview(
                    build: (format) => pdf.save(),
                    allowPrinting: false,
                    allowSharing: false,
                    canChangeOrientation: false,
                    canChangePageFormat: false,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: savePDFToLocalDisk,
                    child: const Text("Save PDF"),
                  ),
                ),
              ],
            ),
    );
  }
}
