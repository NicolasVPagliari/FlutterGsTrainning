import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        '/newcontact': (context) => const NewContactScreen(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Contact> allContacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Lista de contatos"),
      ),
      body: Center(
        child: allContacts.isEmpty
            ? Text("Nenhum contato adicionado ainda")
            : ListView.builder(
                itemCount: allContacts.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(allContacts[index].name),
                    subtitle: Text(allContacts[index].number),
                    trailing: IconButton(
                      onPressed: () => {
                        setState(() {
                          allContacts.removeAt(index);
                        }),
                      },
                      icon: Icon(Icons.delete),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/newcontact').then((result) {
            setState(() {
              allContacts.add(result as Contact);
            });
          });
        },
        tooltip: 'Novo contato',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class NewContactScreen extends StatelessWidget {
  const NewContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final _nameController = TextEditingController();
    final _numberController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Novo contato"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 60),
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      hintText: "Digite o nome",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "O nome deve ser preenchido!";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _numberController,
                    decoration: InputDecoration(
                      hintText: "Digite o número de telefone",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "O número deve ser preenchido!";
                      }

                      if (value.length != 11) {
                        return "O número está incorreto!";
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      final isValid = _formKey.currentState!.validate();
                      if (isValid) {
                        final Contact newContact = Contact(
                          name: _nameController.text,
                          number: _numberController.text,
                        );
                        Navigator.pop(context, newContact);
                      }
                    },
                    child: Text("Salvar"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Contact {
  final String name;
  final String number;

  Contact({required this.name, required this.number});
}
