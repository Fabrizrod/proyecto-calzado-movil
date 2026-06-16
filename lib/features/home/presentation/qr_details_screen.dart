import 'dart:convert';
import 'package:flutter/material.dart';

class QrDetailsScreen extends StatelessWidget {
  final String qrData; // Aquí recibimos la data del código QR escaneado

  const QrDetailsScreen({super.key, required this.qrData});

  @override
  Widget build(BuildContext context) {
    final Color doradoDibas = const Color(0xFFE5C171);
    
    // 1. DECODIFICAMOS EL JSON
    // Convertimos el texto crudo en un Mapa (Diccionario) para usar sus variables
    Map<String, dynamic> data = {};
    bool hasError = false;
    
    try {
      data = jsonDecode(qrData); // Magia pura: de texto a variables
    } catch (e) {
      hasError = true; // Si escanean un QR que no es nuestro (ej. el menú de un chifa), damos error
    }

    return Scaffold(
      backgroundColor: Colors.black,
      
      // BARRA SUPERIOR
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white), // Flecha de retroceso blanca
        title: const Text('Detalle del Pedido', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.white24, height: 1.0),
        ),
      ),
      
      // CUERPO DE LA PANTALLA
      body: hasError
          ? const Center(
              child: Text(
                'QR no válido o formato incorrecto',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Información escaneada:',
                    style: TextStyle(color: Colors.white54, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  
                  // LISTA DE DATOS DEL JSON
                  // Usamos data['clave'] para sacar el valor que nos vino en el QR
                  _buildInfoRow('Cliente', data['customer'] ?? 'No registra', doradoDibas),
                  _buildInfoRow('N° Pedido', data['order_id']?.toString() ?? 'N/A', doradoDibas),
                  _buildInfoRow('Tipo', data['type']?.toString().toUpperCase() ?? 'N/A', doradoDibas),
                  _buildInfoRow('Local', data['location']?.toString().toUpperCase() ?? 'N/A', doradoDibas),
                  _buildInfoRow('Total Pagado', 'S/ ${data['total'] ?? '0.00'}', doradoDibas),
                  
                  const Spacer(), // Empuja el botón hasta abajo

                  // BOTÓN CONFIRMAR ENTREGA
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: doradoDibas,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        // Aquí en el futuro avisaremos a la base de datos
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('✅ Entrega confirmada (Simulación)')),
                        );
                        // Regresamos al Home
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'CONFIRMAR ENTREGA',
                        style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  // Función auxiliar para dibujar cada fila de texto bonito
  Widget _buildInfoRow(String title, String value, Color colorDorado) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 18)),
          Text(value, style: TextStyle(color: colorDorado, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}