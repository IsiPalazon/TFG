import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_reader/providers/scan_list_provider.dart';
import 'package:qr_reader/utils/utils.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      backgroundColor: Theme.of(context).primaryColor,
      child: const Icon(Icons.filter_center_focus, color: Colors.white),
      onPressed: () async {
        final scanListProvider = Provider.of<ScanListProvider>(context, listen: false);

        // TODO: Temporal - borrar cuando el escáner funcione bien
        final barcodeScanRes = 'geo:45.280089,-75.922405';
        final nuevoScan = await scanListProvider.nuevoScan(barcodeScanRes);
        scanListProvider.nuevoScan('geo:15.33,15.66');

        launchURL(context, nuevoScan);

        // Escáner real
        bool scanned = false;
        await showModalBottomSheet(
          context: context,
          builder: (context) => MobileScanner(
            onDetect: (capture) async {
              if (scanned) return;
              scanned = true;

              final barcode = capture.barcodes.first;
              final String? code = barcode.rawValue;

              if (code != null && code.isNotEmpty) {
                await scanListProvider.nuevoScan(code);
              }

              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }
}