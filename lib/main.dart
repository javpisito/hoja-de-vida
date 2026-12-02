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
                            ListTile(
                              leading: const Icon(Icons.link),
                              title: Text(informacionPersonal['linkedin']),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // ---------------- PERFIL Y HABILIDADES ----------------
            Card(
              color: Colors.indigo[100],
              child: ListTile(
                title: const Text("Perfil y habilidades"),
                leading: const Icon(Icons.psychology),
                trailing: const Icon(Icons.arrow_forward_ios_outlined),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: true,
                    builder: (r) {
                      return Scaffold(
                        appBar: AppBar(
                          title: const Text("Perfil y habilidades"),
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                        ),
                        body: ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            const Text(
                              "Perfil profesional",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(informacionPersonal['resumen']),
                            const SizedBox(height: 20),
                            const Text(
                              "Habilidades",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            for (final habilidad in habilidades)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(Icons.check_circle_outline),
                                title: Text(
                                  habilidad['titulo'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(habilidad['detalle']),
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
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${experiencias[index]['empresa']} - ${experiencias[index]['ubicacion']}",
                                    style: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  for (final funcion
                                      in experiencias[index]['funciones'])
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Text("• $funcion"),
                                    ),
                                ],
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
  'linkedin': 'linkedin.com/in/jordanvp',
  'resumen':
      'Estudiante de Ingeniería de Sistemas y desarrollador full stack junior '
      'en SC ADS, donde construyo apps web, chatbots con IA, CRMs e informes '
      'automatizados de publicidad digital. Tengo formación sólida en gestión, '
      'análisis y organización de datos, y experiencia práctica en procesos '
      'administrativos, registro documental y manejo avanzado de herramientas '
      'ofimáticas y bases de datos. Soy responsable, meticuloso y con alta '
      'capacidad para seguir instrucciones estructuradas y cumplir metas '
      'semanales, orientado a la calidad y precisión de la información en '
      'entornos digitales y de trabajo remoto.',
};

final List<Map<String, dynamic>> habilidades = [
  {
    'titulo': 'Desarrollo full stack',
    'detalle':
        'Apps web y móviles con Next.js, React, TypeScript, Flutter y Dart, '
        'desplegadas en Vercel y GitHub Pages.',
  },
  {
    'titulo': 'Tecnología y datos',
    'detalle':
        'Bases de datos (SQL), APIs, Apps Script y automatización con IA.',
  },
  {
    'titulo': 'Tracking y automatización de leads',
    'detalle': 'GoHighLevel (GHL), Meta Pixel y Google Analytics 4.',
  },
  {
    'titulo': 'Gestión y organización',
    'detalle': 'Registro, análisis y trazabilidad de datos.',
  },
  {
    'titulo': 'Herramientas ofimáticas',
    'detalle':
        'Manejo avanzado de Microsoft Office (Excel, Word, Outlook) y Google '
        'Workspace.',
  },
  {
    'titulo': 'Competencias clave',
    'detalle':
        'Seguir instrucciones detalladas, atención al detalle, gestión del '
        'tiempo y trabajo autónomo.',
  },
];

final List<Map<String, dynamic>> estudios = [
  {
    'titulo': 'Ingeniería de Sistemas',
    'fecha': '2023 - Actualidad',
    'descripcion':
        'Pregrado – Institución Universitaria Antonio José Camacho (UNIAJC).',
  },
  {
    'titulo': 'Google Cloud Data Analytics',
    'fecha': '2026-1',
    'descripcion': 'Certificado de análisis de datos en Google Cloud.',
  },
  {
    'titulo': 'Inglés',
    'fecha': 'Nivel B2',
    'descripcion': 'Nivel intermedio alto de comprensión y comunicación.',
  },
  {
    'titulo': 'Bachiller',
    'fecha': '2023',
    'descripcion': 'Educación media – Colegio Cooperativo Coomeva.',
  },
];

final List<Map<String, dynamic>> experiencias = [
  {
    'puesto': 'Ingeniero de desarrollo',
    'empresa': 'SC ADS',
    'ubicacion': 'scads.agency · @scads_latam',
    'fechaInicio': '2026',
    'fechaFin': 'Actualidad',
    'funciones': [
      'Automatización de reportes de desempeño publicitario con conectores '
          'propios en Apps Script y la API de Meta, eliminando herramientas '
          'pagas de terceros.',
      'Creación de apps web funcionales y optimizadas.',
      'Implementación de tracking y automatización de leads (GHL, Meta Pixel, '
          'GA4) en landing pages desplegadas en Vercel.',
      'Desarrollo de chatbots con IA y CRMs para clínicas estéticas.',
    ],
  },
  {
    'puesto': 'Asistente administrativo (becario)',
    'empresa': 'UNIAJC',
    'ubicacion': 'Cali, Colombia',
    'fechaInicio': '2024-1',
    'fechaFin': '2026-1',
    'funciones': [
      'Apoyo en procesos administrativos de la universidad.',
      'Registro documental y organización de la información.',
      'Manejo de herramientas ofimáticas y bases de datos.',
    ],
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
        'anuncios. Los conectores son propios, así que la agencia dejó de '
        'pagar herramientas de terceros para generar estos reportes.',
    'tecnologias': ['Meta Marketing API', 'Apps Script', 'Looker Studio'],
  },
  {
    'nombre': 'Landing pages para clientes',
    'lugar': 'SC ADS',
    'descripcion':
        'Páginas de aterrizaje de una sola página para los clientes de la '
        'agencia, pensadas para recibir el tráfico de la publicidad y '
        'convertirlo en contactos. Siguen una estructura estándar de '
        'secciones y se publican en Vercel. Cada landing tiene tracking con '
        'Meta Pixel y Google Analytics 4, y los contactos que llegan se '
        'envían automáticamente a GoHighLevel para darles seguimiento.',
    'tecnologias': ['Next.js', 'TypeScript', 'Vercel', 'Meta Pixel', 'GA4', 'GHL'],
  },
  {
    'nombre': 'Esta hoja de vida',
    'lugar': 'Desarrollo móvil – UNIAJC',
    'descripcion':
        'Aplicación de hoja de vida hecha en Flutter, con secciones de '
        'información personal, perfil y habilidades, estudios, experiencia, '
        'proyectos y referencias. Está publicada en la web con GitHub Pages.',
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
