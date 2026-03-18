import 'package:flutter/material.dart';
// ignore: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:html' as html;

void main() {
  runApp(const MaterialApp(
    home: LoginMestreDaObra(),
    debugShowCheckedModeBanner: false,
  ));
}

// --- CORES ---
const Color colorPrimary = Color(0xFF004D40);
const Color colorAccent = Color(0xFF00C853);
const Color colorBackground = Color(0xFF121212);
const Color colorCard = Color(0xFF1E1E1E);

class LoginMestreDaObra extends StatelessWidget {
  const LoginMestreDaObra({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBackground,
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const MestreDaObra360())),
          child: const Text("ENTRAR NO SISTEMA AMIL"),
        ),
      ),
    );
  }
}

class MestreDaObra360 extends StatefulWidget {
  const MestreDaObra360({super.key});
  @override
  State<MestreDaObra360> createState() => _MestreDaObra360State();
}

class _MestreDaObra360State extends State<MestreDaObra360> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Notificador de Texto (O segredo para atualizar a aba 3)
  final ValueNotifier<String> _relatorioNotifier = ValueNotifier("Aguardando cálculos...");

  // Controladores
  final _nome = TextEditingController();
  final _fone = TextEditingController();
  final _end = TextEditingController();
  final _largura = TextEditingController(text: "0");
  final _comprimento = TextEditingController(text: "0");
  final _altura = TextEditingController(text: "0");
  final _tamPiso = TextEditingController(text: "0.60");
  final _maoObraValor = TextEditingController(text: "0");
  final _obs = TextEditingController();
  bool _incluirMao = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _executarCalculosERelatorio() {
    double l = double.tryParse(_largura.text.replaceAll(',', '.')) ?? 0;
    double c = double.tryParse(_comprimento.text.replaceAll(',', '.')) ?? 0;
    double a = double.tryParse(_altura.text.replaceAll(',', '.')) ?? 0;
    double p = double.tryParse(_tamPiso.text.replaceAll(',', '.')) ?? 0.60;
    double vMao = double.tryParse(_maoObraValor.text.replaceAll(',', '.')) ?? 0;

    double areaPiso = l * c;
    double areaParede = (l + c) * 2 * a;
    double totalMao = areaPiso * vMao;

    // Montando a String Completa
    String novoTexto = "👷 IMPÉRIO AMIL - ORÇAMENTO\n"
        "👤 CLIENTE: ${_nome.text.toUpperCase()}\n"
        "📞 TEL: ${_fone.text}\n"
        "📍 LOCAL: ${_end.text}\n"
        "----------------------------------\n"
        "📊 ÁREA TOTAL: ${areaPiso.toStringAsFixed(2)}m²\n"
        "🧱 TIJOLOS: ${(areaParede * 17).ceil()} un\n"
        "💎 PISOS: ${(p > 0) ? (areaPiso * 1.10 / (p * p)).ceil() : 0} un\n"
        "📦 ARGAMASSA: ${(areaPiso / 4).ceil()} sacos\n"
        "✨ REJUNTE: ${(areaPiso * 0.5).toStringAsFixed(1)} kg\n"
        "🏗️ CIMENTO: ${(areaParede * 5).ceil()} kg\n"
        "⏳ AREIA: ${(areaParede * 0.02).toStringAsFixed(2)} m³\n"
        "----------------------------------\n"
        "📝 OBS: ${_obs.text}\n";

    if (_incluirMao) {
      novoTexto += "💰 MÃO DE OBRA: R\$ ${totalMao.toStringAsFixed(2)}\n";
    }

    // Atualiza o notificador (A aba 3 vai "acordar" aqui)
    _relatorioNotifier.value = novoTexto;
    
    // Pula para a aba 3
    _tabController.animateTo(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBackground,
      appBar: AppBar(
        title: const Text("MESTRE DA OBRA 360"),
        backgroundColor: colorCard,
        bottom: TabBar(controller: _tabController, tabs: const [
          Tab(text: "CLIENTE"),
          Tab(text: "PROJETO"),
          Tab(text: "RELATÓRIO"),
        ]),
      ),
      body: TabBarView(controller: _tabController, children: [
        // ABA 1
        Padding(padding: const EdgeInsets.all(20), child: Column(children: [
          TextField(controller: _nome, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Nome do Cliente", labelStyle: TextStyle(color: Colors.white70))),
          TextField(controller: _fone, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "WhatsApp", labelStyle: TextStyle(color: Colors.white70))),
          TextField(controller: _end, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Endereço", labelStyle: TextStyle(color: Colors.white70))),
          const Spacer(),
          ElevatedButton(onPressed: () => _tabController.animateTo(1), child: const Text("PRÓXIMO")),
        ])),
        // ABA 2
        SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
          TextField(controller: _largura, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Largura (m)")),
          TextField(controller: _comprimento, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Comprimento (m)")),
          TextField(controller: _altura, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Altura Parede (m)")),
          TextField(controller: _tamPiso, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Tamanho Piso (ex: 0.60)")),
          SwitchListTile(title: const Text("Cobrar Mão de Obra?", style: TextStyle(color: Colors.white)), value: _incluirMao, onChanged: (v) => setState(() => _incluirMao = v)),
          if(_incluirMao) TextField(controller: _maoObraValor, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Valor p/ m²")),
          TextField(controller: _obs, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: "Observações")),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: colorAccent, minimumSize: const Size(double.infinity, 60)),
            onPressed: _executarCalculosERelatorio, // CHAMA A FUNÇÃO QUE CALCULA, MUDA O TEXTO E PULA A ABA
            child: const Text("GERAR CÁLCULOS AGORA", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ])),
        // ABA 3: O RELATÓRIO
        Padding(padding: const EdgeInsets.all(20), child: Column(children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: colorCard, borderRadius: BorderRadius.circular(10), border: Border.all(color: colorAccent)),
              child: ValueListenableBuilder(
                valueListenable: _relatorioNotifier, // ELE "ESCUTA" A MUDANÇA
                builder: (context, String texto, child) {
                  return SingleChildScrollView(child: Text(texto, style: const TextStyle(color: Colors.white, fontSize: 16)));
                },
              ),
            ),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {
              String f = _fone.text.replaceAll(RegExp(r'[^0-9]'), '');
              html.window.open("https://wa.me/$f?text=${Uri.encodeComponent(_relatorioNotifier.value)}", '_blank');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text("ENVIAR WHATSAPP"),
          ),
        ])),
      ]),
    );
  }
}