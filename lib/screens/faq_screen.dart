import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    (
      question: '¿Cómo registro un nuevo alumno?',
      answer:
          'Ve al menú principal y selecciona "Registrar Alumno". Completa los datos del formulario y presiona "Guardar Alumno".'
    ),
    (
      question: '¿Dónde veo los alumnos registrados?',
      answer:
          'En el menú principal, selecciona "Listar Alumnos". Allí podrás ver todos los alumnos registrados y eliminarlos si es necesario.'
    ),
    (
      question: '¿Cómo edito la información de un alumno?',
      answer:
          'Actualmente la aplicación no permite editar alumnos. Debes eliminar el registro y volver a crearlo.'
    ),
    (
      question: '¿Los datos se guardan en la nube?',
      answer:
          'No, los datos se almacenan solo en memoria local. Al cerrar la aplicación los datos se perderán.'
    ),
    (
      question: '¿Cómo cierro sesión?',
      answer:
          'Ve al menú principal y selecciona "Cerrar Sesión". Confirma tu acción en el diálogo que aparecerá.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preguntas Frecuentes'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _faqs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final faq = _faqs[index];
            return Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 4,
                ),
                childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                shape: const Border(),
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7E57C2).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.help_outline,
                    color: Color(0xFF7E57C2),
                    size: 20,
                  ),
                ),
                title: Text(
                  faq.question,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                children: [
                  Text(
                    faq.answer,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
