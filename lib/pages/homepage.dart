import 'package:conv_moedas/main.dart';
import 'package:conv_moedas/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:conv_moedas/widgets/currency_controler.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final realController = TextEditingController();
  final dolarController = TextEditingController();
  final euroController = TextEditingController();
  final pesoController = TextEditingController();
  final yenController = TextEditingController();
  final bitcoinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("\$ Conversor \$"),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),
      body: FutureBuilder<Map>(
        future: getData(),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.none:
            case ConnectionState.waiting:
              return Center(
                child: Text(
                  "Carregando Dados...",
                  style: TextStyle(color: Colors.amber, fontSize: 25),
                  textAlign: TextAlign.center,
                ),
              );
            default:
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    "Erro ao Carregar Dados",
                    style: TextStyle(color: Colors.amber, fontSize: 25),
                    textAlign: TextAlign.center,
                  ),
                );
              } else {
                final currencyControler = CurrencyControler(
                  realController: realController,
                  dolarController: dolarController,
                  euroController: euroController,
                  dolar: snapshot.data?["results"]["currencies"]["USD"]["buy"],
                  euro: snapshot.data?["results"]["currencies"]["EUR"]["buy"],
                );
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.monetization_on,
                        size: 150,
                        color: Colors.amber,
                      ),
                      CustomTextFormField(
                        labelText: "Real",
                        prefixText: "R\$",
                        controller: realController,
                        function: currencyControler.realChanged,
                      ),
                      CustomTextFormField(
                        labelText: "Dólar",
                        prefixText: "US\$",
                        controller: dolarController,
                        function: currencyControler.dolarChanged,
                      ),
                      CustomTextFormField(
                        labelText: "Euro",
                        prefixText: "€",
                        controller: euroController,
                        function: currencyControler.euroChanged,
                      ),
                    ],
                  ),
                );
              }
          }
        },
      ),
    );
  }
}
