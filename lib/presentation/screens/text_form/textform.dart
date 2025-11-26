import 'package:flutter/material.dart';

class Textform extends StatefulWidget {
  const Textform({super.key});

  @override
  State<Textform> createState() => _TextformState();
}

@override
State<Textform> createState() => _TextformState();

class _TextformState extends State<Textform> {
  final _formKey = GlobalKey<FormState>();

  String nombre = "";
  String email = "";
  String password = "";
  String confirmarPassword = "";
  int? edad;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Formulario")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.isEmpty) ? "Nombre requerido" : null,
                onSaved: (v) => nombre = v ?? "",
              ),
              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Correo",
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Ingrese su correo";
                  if (!v.contains("@")) return "Correo inválido";
                  return null;
                },
                onSaved: (v) => email = v ?? "",
              ),
              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Contraseña",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (v) =>
                    (v == null || v.isEmpty) ? "Ingrese su contraseña" : null,
                onSaved: (v) => password = v ?? "",
              ),
              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Confirmar contraseña",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (v) {
                  if (v == null || v.isEmpty) return "Confirme la contraseña";
                  if (v != password) return "Las contraseñas no coinciden";
                  return null;
                },
                onSaved: (v) => confirmarPassword = v ?? "",
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<int>(
                decoration: const InputDecoration(
                  labelText: "Edad",
                  border: OutlineInputBorder(),
                ),
                initialValue: edad,
                items: List.generate(
                  63,
                  (i) => DropdownMenuItem(
                    value: i + 0,
                    child: Text("Edad: ${i + 0}"),
                  ),
                ),
                validator: (v) => (v == null) ? "Seleccione edad" : null,
                onChanged: (v) => setState(() => edad = v),
              ),

              const SizedBox(height: 24),

              FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Datos guardados:\n"
                          "Nombre: $nombre\n"
                          "Email: $email\n"
                          "Edad: $edad",
                        ),
                      ),
                    );
                  }
                },
                child: const Text("Enviar/guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
