import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:image_picker/image_picker.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  // Controlador para manejar la cámara, linterna, etc.
  MobileScannerController cameraController = MobileScannerController();
  final Color doradoDibas = const Color(0xFFE5C171);

  @override
  void dispose() {
    // Importante: apagar la cámara cuando salimos de la pantalla para ahorrar batería
    cameraController.dispose();
    super.dispose();
  }

  // FUNCIÓN 1: Agarrar imagen QR de la galería
  Future<void> _pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    // Abrimos la galería para elegir UNA imagen
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return; // Si cancela, no hacemos nada

    // Analizamos la imagen elegida buscando un QR
    final BarcodeCapture? barcodes = await cameraController.analyzeImage(image.path);

    if (barcodes != null && barcodes.barcodes.isNotEmpty) {
      final String? code = barcodes.barcodes.first.displayValue;
      if (code != null) {
        // ¡Encontramos el código en la foto!
        _onQrDetected(code);
      }
    } else {
      // Si no hay QR en la foto, avisamos al usuario
      if(mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('❌ No se encontró código QR en la imagen')),
        );
      }
    }
  }

  // FUNCIÓN central que ejecutamos cuando detectamos un QR (Cámara o Galería)
  void _onQrDetected(String rawQrData) {
    // Por ahora solo imprimimos la "data fantasma" (Imagen 4) en la terminal
    debugPrint("------------------------------------------------");
    debugPrint("¡🔥 QR DETECTADO FANTASMA! 🔥");
    debugPrint("Data Cruda: $rawQrData");
    debugPrint("------------------------------------------------");

    // TODO PROMPT SIGUIENTE: Aquí haremos el JSON decode y la navegación a la pantalla de detalles (Imagen 5)
    
    // Cerramos esta pantalla devolviendo la data
    if(mounted) Navigator.pop(context, rawQrData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. LA CÁMARA (Fondo)
          MobileScanner(
            controller: cameraController,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              if (barcodes.isNotEmpty) {
                final String? code = barcodes.first.displayValue;
                if (code != null) {
                  _onQrDetected(code); // Detección exitosa desde cámara
                }
              }
            },
          ),

          // 2. OVERLAY VISUAL (Capa de diseño encima)
          SafeArea(
            child: Column(
              children: [
                // BARRA SUPERIOR (X y Linterna)
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Botón X (Cerrar)
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white, size: 30),
                        onPressed: () => Navigator.pop(context), // Cierra la pantalla
                      ),
                      // Botón Linterna (CORREGIDO PARA LA VERSIÓN 5.0+)
                      ValueListenableBuilder(
                        valueListenable: cameraController, // <-- AHORA ESCUCHA AL CONTROLADOR COMPLETO
                        builder: (context, state, child) {
                          // Extraemos el estado de la linterna desde el estado global (state.torchState)
                          switch (state.torchState) {
                            case TorchState.off:
                              return IconButton(
                                icon: const Icon(Icons.flash_off, color: Colors.white24),
                                onPressed: () => cameraController.toggleTorch(),
                              );
                            case TorchState.on:
                              return IconButton(
                                icon: Icon(Icons.flash_on, color: doradoDibas),
                                onPressed: () => cameraController.toggleTorch(),
                              );
                            default:
                              return const Icon(Icons.flash_off, color: Colors.white24);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                
                const Spacer(), // Empuja el resto hacia abajo

                // ZONA DEL QR (Placeholder visual del cuadrado)
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white54, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Escanea un QR con tu cámara',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),

                const Spacer(), // Empuja el botón de galería hacia abajo

                // BOTÓN INFERIOR (Subir imagen de galería)
                Padding(
                  padding: const EdgeInsets.only(bottom: 30.0),
                  child: Center(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      height: 55,
                      child: ElevatedButton.icon(
                        onPressed: _pickImageFromGallery, // Llama a la función de galería
                        icon: const Icon(Icons.image, color: Colors.black),
                        label: const Text(
                          'Subir una imagen con QR',
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD9D9D9), // Gris claro del mockup
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}