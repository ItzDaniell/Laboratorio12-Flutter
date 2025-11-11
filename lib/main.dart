import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Flutter Demo',
      theme: CupertinoThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        primaryColor: CupertinoColors.systemCyan,
      ),
      home: const Login(),
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  bool get _canSubmit =>
      _emailCtrl.text.trim().isNotEmpty && _passCtrl.text.isNotEmpty;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _onSubmit() {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => const MenuPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32),
                  const Icon(CupertinoIcons.person_circle, size: 64, color: CupertinoColors.activeBlue),
                  const SizedBox(height: 12),
                  const Text(
                    'Bienvenido',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Inicia sesión para continuar',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: CupertinoColors.secondaryLabel),
                  ),
                  const SizedBox(height: 20),
                  CupertinoFormSection.insetGrouped(
                    children: [
                      CupertinoTextFormFieldRow(
                        controller: _emailCtrl,
                        placeholder: 'Email',
                        prefix: const Icon(CupertinoIcons.mail),
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) => setState(() {}),
                      ),
                      CupertinoFormRow(
                        prefix: const Icon(CupertinoIcons.lock),
                        child: CupertinoTextField(
                          controller: _passCtrl,
                          placeholder: 'Contraseña',
                          obscureText: _obscure,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) {
                            if (_canSubmit) _onSubmit();
                          },
                          onChanged: (_) => setState(() {}),
                          suffix: CupertinoButton(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            minSize: 0,
                            onPressed: () => setState(() => _obscure = !_obscure),
                            child: Icon(_obscure ? CupertinoIcons.eye : CupertinoIcons.eye_slash),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 52,
                    child: CupertinoButton.filled(
                      borderRadius: BorderRadius.circular(12),
                      onPressed: _canSubmit ? _onSubmit : null,
                      child: const Text('Iniciar sesión'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  CupertinoButton(
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    child: const Text('¿Olvidaste tu contraseña?'),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Menú de Opciones",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 52,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (context) => const ListPage()),
                    );
                  },
                  child: const Text("Listado de Productos"),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
                  ],
                  border: Border.fromBorderSide(BorderSide(color: CupertinoColors.separator)),
                ),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (context) => const FormPage()),
                    );
                  },
                  child: const Text("Formulario de Productos"),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
                  ],
                  border: Border.fromBorderSide(BorderSide(color: CupertinoColors.separator)),
                ),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (context) => const FormPage()),
                    );
                  },
                  child: const Text("Configuración"),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
                  ],
                  border: Border.fromBorderSide(BorderSide(color: CupertinoColors.separator)),
                ),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (context) => const Login()),
                    );
                  },
                  child: const Text("Salir de la sesión"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = const [
      {
        'nombre': 'Producto A',
        'precio': 19.99,
        'cantidad': 5,
      },
      {
        'nombre': 'Producto B',
        'precio': 9.50,
        'cantidad': 12,
      },
      {
        'nombre': 'Producto C',
        'precio': 29.00,
        'cantidad': 3,
      },
      {
        'nombre': 'Producto D',
        'precio': 15.75,
        'cantidad': 8,
      },
      {
        "nombre": "Producto E",
        "precio": 25.50,
        "cantidad": 6,
      },
      {
        "nombre": "Producto F",
        "precio": 12.75,
        "cantidad": 10,
      },
      {
        'nombre': 'Producto G',
        'precio': 15.75,
        'cantidad': 8,
      },
      {
        "nombre": "Producto H",
        "precio": 25.50,
        "cantidad": 6,
      },
      {
        "nombre": "Producto I",
        "precio": 12.75,
        "cantidad": 10,
      },
      {
        "nombre": "Producto J",
        "precio": 12.75,
        "cantidad": 10,
      }
    ];

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(middle: Text("Listado")),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "Listado de Productos",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  CupertinoButton.filled(
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) => const FormPage(),
                        ),
                      );
                    },
                    child: const Text("Agregar Producto"),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.topCenter,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.start,
                  children: products
                      .map<Widget>(
                      (p) => Container(
                        width: 180,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000), // 10% black
                              blurRadius: 12,
                              offset: Offset(0, 6),
                            ),
                          ],
                          border: Border.fromBorderSide(
                            BorderSide(color: CupertinoColors.separator),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['nombre'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(CupertinoIcons.tag, size: 16),
                                    const SizedBox(width: 4),
                                    Text('\$${(p['precio'] as num).toStringAsFixed(2)}',
                                        style: const TextStyle(color: CupertinoColors.secondaryLabel)),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(CupertinoIcons.cube_box, size: 16),
                                    const SizedBox(width: 4),
                                    Text('x${p['cantidad']}',
                                        style: const TextStyle(color: CupertinoColors.secondaryLabel)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _nombreCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final _cantidadCtrl = TextEditingController();

  bool get _canSubmit {
    final nombre = _nombreCtrl.text.trim();
    final precio = double.tryParse(_precioCtrl.text.replaceAll(',', '.'));
    final cantidad = int.tryParse(_cantidadCtrl.text);
    return nombre.isNotEmpty && (precio != null && precio >= 0) && (cantidad != null && cantidad >= 0);
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _precioCtrl.dispose();
    _cantidadCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final nombre = _nombreCtrl.text.trim();
    final precio = double.tryParse(_precioCtrl.text.replaceAll(',', '.'));
    final cantidad = int.tryParse(_cantidadCtrl.text);

    if (!_canSubmit) return;

    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Producto guardado'),
        content: Text('"$nombre" por \\${precio!.toStringAsFixed(2)} (x${cantidad!})'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(middle: Text('Formulario')),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Nuevo Producto',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              CupertinoFormSection.insetGrouped(
                header: const Text('Datos'),
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _nombreCtrl,
                    placeholder: 'Nombre',
                    prefix: const Icon(CupertinoIcons.cube),
                    textInputAction: TextInputAction.next,
                    onChanged: (_) => setState(() {}),
                  ),
                  CupertinoTextFormFieldRow(
                    controller: _precioCtrl,
                    placeholder: 'Precio',
                    prefix: const Icon(CupertinoIcons.tag),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.next,
                    onChanged: (_) => setState(() {}),
                  ),
                  CupertinoTextFormFieldRow(
                    controller: _cantidadCtrl,
                    placeholder: 'Cantidad',
                    prefix: const Icon(CupertinoIcons.number),
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    onChanged: (_) => setState(() {}),
                    onFieldSubmitted: (_) {
                      if (_canSubmit) _submit();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 52,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(12),
                  onPressed: _canSubmit ? _submit : null,
                  child: const Text('Guardar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
