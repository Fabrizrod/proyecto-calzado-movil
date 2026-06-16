import 'package:flutter/material.dart';
import 'qr_scanner_screen.dart';
import 'qr_details_screen.dart'; // Mantener las importaciones

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos el color dorado exacto
    final Color doradoDibas = const Color(0xFFE5C171);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. ÁREA SUPERIOR (Logo centrado)
              const SizedBox(height: 10),
              Center(
                child: Image.asset(
                  'assets/logodivas.png', // Asegúrate de que el nombre coincida en tu pubspec.yaml
                  height: 60,
                ),
              ),
              const SizedBox(height: 10),
              // Línea divisoria sutil arriba
              Container(color: Colors.white24, height: 1.0),
              const SizedBox(height: 40),

              // 2. TEXTOS DE BIENVENIDA Y UBICACIÓN
              const Text(
                'Hola, Felix',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.location_on, color: doradoDibas, size: 20),
                  const SizedBox(width: 8),
                  const Text(
                    'Local Trujillo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),

              // 3. EL BOTÓN GIGANTE CON BORDES DORADOS
              // Usamos GestureDetector para detectar el toque en todo el cuadrado
              Center(
                child: GestureDetector(
                  onTap: () async {
                    // Mantenemos la lógica que ya funcionaba
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QrScannerScreen(),
                      ),
                    );

                    if (result != null && context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              QrDetailsScreen(qrData: result.toString()),
                        ),
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    decoration: BoxDecoration(
                      border: Border.all(color: doradoDibas, width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.camera_alt_outlined,
                            color: doradoDibas, size: 80),
                        const SizedBox(height: 10),
                        Text(
                          'ESCANEAR\nCODIGO QR',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: doradoDibas,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Eliminada la sección de "Pedidos pendientes" según lo acordado
            ],
          ),
        ),
      ),
      
      // 4. BARRA DE NAVEGACIÓN INFERIOR (Estilo original)
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white24, width: 1.0)),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.black,
          type: BottomNavigationBarType.fixed,
          currentIndex: 0, // Índice 0 para 'Inicio'
          unselectedItemColor: Colors.white,
          selectedItemColor: doradoDibas,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(
                icon: Icon(Icons.history), label: 'Historial de entregas'),
            BottomNavigationBarItem(
                icon: Icon(Icons.logout), label: 'Cerrar Sesión'),
          ],
        ),
      ),
    );
  }
}