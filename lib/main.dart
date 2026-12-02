import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Hoja de vida · Jordan Vásquez",
      debugShowCheckedModeBanner: false,
      home: const Base(),
    );
  }
}

class Base extends StatefulWidget {
  const Base({super.key});

  @override
  State<Base> createState() => _BaseState();
}

class _BaseState extends State<Base> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi hoja de vida"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            ClipOval(
              child: Image.asset(
                'assets/images/foto.webp',
                width: 160,
                height: 160,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.35),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              informacionPersonal['nombre'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(informacionPersonal['profesion']),
            const SizedBox(height: 16),

            // ---------------- INFORMACIÓN PERSONAL ----------------
            Card(
              color: Colors.cyan,
              child: ListTile(
                title: const Text("Información personal"),
                leading: const Icon(Icons.person),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Información personal"),
                          backgroundColor: Colors.cyan,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView(
                          children: [
                            const SizedBox(height: 20),
                            const Center(
                              child: CircleAvatar(
                                radius: 50,
                                child: Icon(Icons.person, size: 60),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Center(
                              child: Text(
                                informacionPersonal['nombre'],
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Center(
                              child: Text(informacionPersonal['profesion']),
                            ),
                            const SizedBox(height: 20),
                            ListTile(
                              leading: const Icon(Icons.email),
                              title: Text(informacionPersonal['email']),
                            ),
                            ListTile(
                              leading: const Icon(Icons.phone),
                              title: Text(informacionPersonal['telefono']),
                            ),
                            ListTile(
                              leading: const Icon(Icons.location_on),
                              title: Text(informacionPersonal['ciudad']),
                            ),
                            ListTile(
                              leading: const Icon(Icons.cake),
                              title: Text(informacionPersonal['nacimiento']),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // ---------------- ESTUDIOS ----------------
            Card(
              color: Colors.teal[200],
              child: ListTile(
                title: const Text("Estudios realizados"),
                leading: const Icon(Icons.school),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Estudios realizados"),
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView.builder(
                          itemCount: estudios.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(
                                estudios[index]['titulo'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                estudios[index]['descripcion'],
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              trailing: Text(estudios[index]['fecha']),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // ---------------- EXPERIENCIA LABORAL ----------------
            Card(
              color: Colors.deepPurple[200],
              child: ListTile(
                title: const Text("Experiencia laboral"),
                leading: const Icon(Icons.work),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Experiencia Laboral"),
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView.builder(
                          itemCount: experiencias.length,
                          itemBuilder: (BuildContext context, int index) {
                            return ListTile(
                              title: Text(
                                experiencias[index]['puesto'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                experiencias[index]['empresa'] +
                                    " - " +
                                    experiencias[index]['ubicacion'],
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              trailing: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(experiencias[index]['fechaInicio']),
                                  Text(experiencias[index]['fechaFin']),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // ---------------- PROYECTOS ----------------
            Card(
              color: Colors.blue[200],
              child: ListTile(
                title: const Text("Proyectos actuales"),
                leading: const Icon(Icons.rocket_launch),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Proyectos actuales"),
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: proyectos.length,
                          itemBuilder: (BuildContext context, int index) {
                            final proyecto = proyectos[index];
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      proyecto['nombre'],
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      proyecto['lugar'],
                                      style: const TextStyle(
                                        fontStyle: FontStyle.italic,
                                        color: Colors.blueGrey,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(proyecto['descripcion']),
                                    const SizedBox(height: 10),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: [
                                        for (final tecnologia
                                            in proyecto['tecnologias'])
                                          Chip(
                                            label: Text(tecnologia),
                                            visualDensity:
                                                VisualDensity.compact,
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // ---------------- REFERENCIAS ----------------
            Card(
              color: Colors.orange[200],
              child: ListTile(
                title: const Text("Referencias"),
                leading: const Icon(Icons.people),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Referencias"),
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView.builder(
                          itemCount: referencias.length,
                          itemBuilder: (BuildContext context, int index) {
                            return ListTile(
                              title: Text(
                                referencias[index]['nombre'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                referencias[index]['cargo'] +
                                    " - " +
                                    referencias[index]['empresa'],
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              trailing: Text(referencias[index]['telefono']),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // ---------------- ACERCA DE ----------------
            Card(
              color: Colors.green[100],
              child: ListTile(
                title: const Text("Acerca de..."),
                leading: const Icon(Icons.developer_mode_outlined),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Acerca de..."),
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView.builder(
                          itemCount: programadores.length,
                          itemBuilder: (BuildContext context, int index) {
                            return ListTile(
                              title: Text(
                                programadores[index]['nombre'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                programadores[index]['especialidad'],
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              trailing: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(programadores[index]['proyectos'][0]),
                                  Text(programadores[index]['proyectos'][1]),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// DATOS (aquí cambias la información por la tuya)
// =====================================================

final Map<String, dynamic> informacionPersonal = {
  'nombre': 'Jordan Alexis Vásquez Puertocarrero',
  'profesion': 'Estudiante de Ingeniería de Sistemas – UNIAJC',
  'email': 'javp182005@gmail.com',
  'telefono': '+57 313 763 6321',
  'ciudad': 'Jamundí, Valle del Cauca',
  'nacimiento': '07/08/2005',
};

final List<Map<String, dynamic>> estudios = [
  {
    'titulo': 'Ingeniería de Sistemas',
    'fecha': 'En curso',
    'descripcion': 'UNIAJC – Institución Universitaria Antonio José Camacho.',
  },
  {
    'titulo': 'Certificación en Google Cloud',
    'fecha': '2026-1',
    'descripcion': 'Servicios y fundamentos de computación en la nube.',
  },
  {
    'titulo': 'Inglés',
    'fecha': 'Nivel B1',
    'descripcion': 'Nivel intermedio de comprensión y comunicación.',
  },
  {
    'titulo': 'Bachiller',
    'fecha': '2023',
    'descripcion': 'Colegio Cooperativo Coomeva.',
  },
];

final List<Map<String, dynamic>> experiencias = [
  {
    'puesto': 'Ingeniero de desarrollo',
    'empresa': 'SC ADS',
    'ubicacion': 'scads.agency · @scads_latam',
    'fechaInicio': '2026',
    'fechaFin': 'Actualidad',
    'descripcion':
        'Chatbots con IA, CRMs para clínicas estéticas e informes embebidos e importados de Meta Ads.',
  },
  {
    'puesto': 'Becario administrativo',
    'empresa': 'UNIAJC',
    'ubicacion': 'Cali, Colombia',
    'fechaInicio': '2024-1',
    'fechaFin': '2026-1',
    'descripcion': 'Apoyo en procesos administrativos de la universidad.',
  },
];

final List<Map<String, dynamic>> proyectos = [
  {
    'nombre': 'Chatbots con inteligencia artificial',
    'lugar': 'SC ADS',
    'descripcion':
        'Asistentes conversacionales con IA para los clientes de la agencia. '
        'Atienden a las personas que escriben a partir de los anuncios, '
        'responden las preguntas frecuentes del negocio con su propio tono, '
        'recogen los datos del interesado y pasan la conversación a un asesor '
        'cuando hace falta. Así el negocio responde rápido a cualquier hora y '
        'no pierde clientes potenciales.',
    'tecnologias': ['IA generativa', 'WhatsApp', 'Automatización'],
  },
  {
    'nombre': 'CRM para clínicas estéticas',
    'lugar': 'SC ADS',
    'descripcion':
        'Sistemas de gestión de clientes hechos a la medida de clínicas '
        'estéticas. Reúnen en un solo lugar los pacientes que llegan por la '
        'publicidad, el estado de cada uno (nuevo, contactado, agendado, '
        'atendido) y el historial de seguimiento, para que el equipo de la '
        'clínica sepa a quién llamar y cuántos contactos terminan en cita.',
    'tecnologias': ['CRM', 'Bases de datos', 'Desarrollo web'],
  },
  {
    'nombre': 'Informes de Meta Ads',
    'lugar': 'SC ADS',
    'descripcion':
        'Informes de resultados de las campañas de Facebook e Instagram, '
        'importados desde la API de Meta y embebidos en paneles de Looker '
        'Studio. Muestran el gasto, los mensajes, el alcance, los clics y el '
        'costo por resultado de cada cliente, actualizados automáticamente, '
        'para que el cliente vea sus números sin entrar al Administrador de '
        'anuncios.',
    'tecnologias': ['Meta Marketing API', 'Apps Script', 'Looker Studio'],
  },
  {
    'nombre': 'Landing pages para clientes',
    'lugar': 'SC ADS',
    'descripcion':
        'Páginas de aterrizaje de una sola página para los clientes de la '
        'agencia, pensadas para recibir el tráfico de la publicidad y '
        'convertirlo en contactos. Siguen una estructura estándar de '
        'secciones, se publican en Vercel y miden las visitas con Google '
        'Analytics.',
    'tecnologias': ['Next.js', 'TypeScript', 'Vercel', 'GA4'],
  },
  {
    'nombre': 'BombaCar',
    'lugar': 'Desarrollo móvil – UNIAJC',
    'descripcion':
        'Aplicación móvil para un concesionario de vehículos. Tiene inicio de '
        'sesión, catálogo de vehículos con su disponibilidad, detalle de cada '
        'carro, solicitud de prueba de manejo y de servicio, y una pantalla '
        'con el seguimiento de las solicitudes del cliente. Usa datos '
        'simulados en memoria y una identidad visual propia.',
    'tecnologias': ['Flutter', 'Dart'],
  },
  {
    'nombre': 'MODO VIVO',
    'lugar': 'Proyecto propio',
    'descripcion':
        'Tienda en línea de productos útiles para el día a día, con el lema '
        '"Pequeños hallazgos. Días más fáciles." Incluye catálogo, página de '
        'cada producto, pedidos con pago en línea o contraentrega, '
        'confirmación del pedido y páginas de políticas de la tienda.',
    'tecnologias': ['Next.js', 'React', 'TypeScript'],
  },
  {
    'nombre': 'Archipiélago',
    'lugar': 'Proyecto propio',
    'descripcion':
        'Juego de estrategia por turnos para 3 o 4 jugadores en un tablero de '
        'hexágonos. Los jugadores recolectan recursos, comercian y construyen '
        'caminos, aldeas y ciudades hasta llegar a 10 puntos de victoria. Se '
        'juega en el navegador, en el mismo computador o contra bots, y el '
        'motor del juego tiene pruebas automáticas.',
    'tecnologias': ['TypeScript', 'Vite', 'Vitest'],
  },
  {
    'nombre': 'Esta hoja de vida',
    'lugar': 'Desarrollo móvil – UNIAJC',
    'descripcion':
        'Aplicación de hoja de vida hecha en Flutter, con secciones de '
        'información personal, estudios, experiencia, proyectos y '
        'referencias. Está publicada en la web con GitHub Pages.',
    'tecnologias': ['Flutter', 'Dart', 'GitHub Pages'],
  },
];

final List<Map<String, dynamic>> referencias = [
  {
    'nombre': 'Disponibles a solicitud',
    'cargo': 'Escribir a',
    'empresa': 'javp182005@gmail.com',
    'telefono': '',
  },
];

final List<Map<String, dynamic>> programadores = [
  {
    'nombre': 'Jordan Alexis Vásquez Puertocarrero',
    'especialidad': 'Ingeniero de desarrollo en SC ADS',
    'proyectos': ['Chatbots con IA', 'CRMs e informes Meta Ads'],
  },
];
