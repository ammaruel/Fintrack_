// import 'package:flutter/material.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';

// class ScanningPage extends StatefulWidget {
//   const ScanningPage({super.key});

//   @override
//   State<ScanningPage> createState() => _ScanningPageState();
// }

// class _ScanningPageState extends State<ScanningPage> {
//   bool isFlashOn = false;
//   final Color mainColor = const Color(0xFF008E89);
//   final MobileScannerController cameraController = MobileScannerController();

//   @override
//   void dispose() {
//     cameraController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // ===== APP BAR GRADIENT =====
//           Container(
//             padding: const EdgeInsets.only(top: 40, left: 10, right: 10, bottom: 10),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [mainColor, mainColor.withOpacity(0.8)],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//                 const Icon(Icons.download_outlined, color: Colors.white, size: 26),
//               ],
//             ),
//           ),

//           const SizedBox(height: 16),
//           const Text(
//             "Scan Shopping Receipt Here",
//             style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
//           ),
//           const SizedBox(height: 10),

//           // ===== SCAN AREA =====
//           Expanded(
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(20),
//                   child: MobileScanner(
//                     controller: cameraController,
//                     onDetect: (capture) {
//                       final List<Barcode> barcodes = capture.barcodes;
//                       for (final barcode in barcodes) {
//                         debugPrint('Barcode found! ${barcode.rawValue}');
//                       }
//                     },
//                   ),
//                 ),

//                 // Frame kotak
//                 Container(
//                   width: 250,
//                   height: 250,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade400, width: 4),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 20),

//           // ===== BUTTONS (Flash & Gallery) =====
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               FloatingActionButton(
//                 heroTag: "flash",
//                 backgroundColor: mainColor,
//                 onPressed: () {
//                   setState(() {
//                     isFlashOn = !isFlashOn;
//                     cameraController.toggleTorch();
//                   });
//                 },
//                 child: Icon(
//                   isFlashOn ? Icons.flash_on : Icons.flash_off,
//                   color: Colors.white,
//                 ),
//               ),
//               FloatingActionButton(
//                 heroTag: "gallery",
//                 backgroundColor: mainColor,
//                 onPressed: () {
//                   // TODO: buka galeri untuk upload struk
//                 },
//                 child: const Icon(Icons.image, color: Colors.white),
//               ),
//             ],
//           ),

//           const SizedBox(height: 40),
//         ],
//       ),
//     );
//   }
// }

