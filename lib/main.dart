import 'package:flutter/material.dart';
// ignore: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:html' as html;

void main() {
  runApp(const MaterialApp(
    home: LoginMestreDaObra(),
    debugShowCheckedModeBanner: false,
  ));
}

// --- BANCO DE DADOS TEMPORÁRIO ---
Map<String, String> usuariosCadastrados = {
  "amilcar": "1234",
  "mestre_obra": "8888",
};

// --- PALETA DE CORES DO DESIGN ---
const Color colorPrimary = Color(0xFF004D40); 
const Color colorAccent = Color(0xFF00C853);  
const Color colorBackground = Color(0xFF121212); 
const Color colorCard = Color(0xFF1E1E1E); 
const Color colorText = Colors.white70; 
const Color colorTextHeader = Colors.white; 

// --- TELA DE LOGIN ---
class LoginMestreDaObra extends StatefulWidget {
  const LoginMestreDaObra({super.key});
  @override
  State<LoginMestreDaObra> createState() => _LoginMestreDaObraState();
}

class _LoginMestreDaObraState extends State<LoginMestreDaObra> {
  final _u = TextEditingController();
  final _s = TextEditingController();

  void _entrar() {
    String user = _u.text.trim().toLowerCase();
    String pass = _s.text.trim();

    if (usuariosCadastrados.containsKey(user) && usuariosCadastrados[user] == pass) {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (c) => MestreDaObra360(profissional: user)
      ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuário ou senha incorretos"), backgroundColor: Colors.redAccent)
      );
    }
  }

  void _abrirCadastro() {
    showDialog(
      context: context,
      builder: (context) {
        final novoU = TextEditingController();
        final novoS = TextEditingController();
        return AlertDialog(
          backgroundColor: colorCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text("Novo Cadastro de Profissional", style: TextStyle(color: colorTextHeader)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: novoU, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Nome de Usuário", labelStyle: TextStyle(color: colorText))),
              TextField(controller: novoS, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Senha", labelStyle: TextStyle(color: colorText)), obscureText: true),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("CANCELAR", style: TextStyle(color: colorText))),
            ElevatedButton(
              onPressed: () {
                if (novoU.text.isNotEmpty && novoS.text.isNotEmpty) {
                  setState(() {
                    usuariosCadastrados[novoU.text.toLowerCase()] = novoS.text;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Cadastro realizado com sucesso!"), backgroundColor: colorAccent)
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: colorPrimary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
              child: const Text("CADASTRAR", style: TextStyle(color: Colors.white)),
            )
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBackground,
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 380),
          padding: const EdgeInsets.all(35),
          decoration: BoxDecoration(
            color: colorCard, 
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: colorAccent.withOpacity(0.15), blurRadius: 25, spreadRadius: 1)]
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.engineering_rounded, size: 85, color: colorAccent),
            const SizedBox(height: 15),
            const Text("MESTRE DA OBRA 360", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 26, color: colorTextHeader, letterSpacing: 1.1)),
            const SizedBox(height: 35),
            TextField(controller: _u, style: const TextStyle(color: colorTextHeader), decoration: InputDecoration(labelText: "Usuário", prefixIcon: const Icon(Icons.person, color: colorText), labelStyle: const TextStyle(color: colorText), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: colorText.withOpacity(0.3))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: colorAccent)))),
            const SizedBox(height: 20),
            TextField(controller: _s, style: const TextStyle(color: colorTextHeader), decoration: InputDecoration(labelText: "Senha", prefixIcon: const Icon(Icons.lock, color: colorText), labelStyle: const TextStyle(color: colorText), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: colorText.withOpacity(0.3))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: colorAccent)))),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _entrar, 
              style: ElevatedButton.styleFrom(backgroundColor: colorPrimary, minimumSize: const Size(double.infinity, 60), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), elevation: 5), 
              child: const Text("ENTRAR", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))
            ),
            const SizedBox(height: 15),
            TextButton(onPressed: _abrirCadastro, child: const Text("Ainda não tem conta? Cadastre-se aqui", style: TextStyle(color: colorAccent, fontSize: 12, decoration: TextDecoration.underline)))
          ]),
        ),
      ),
    );
  }
}

// --- TELA DE ADMINISTRAÇÃO (ADM) ---
class PainelAdm extends StatefulWidget {
  const PainelAdm({super.key});
  @override
  State<PainelAdm> createState() => _PainelAdmState();
}

class _PainelAdmState extends State<PainelAdm> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBackground,
      appBar: AppBar(title: const Text("GERENCIAR USUÁRIOS", style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: Colors.red[900], centerTitle: true, elevation: 8),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        itemCount: usuariosCadastrados.length,
        itemBuilder: (context, index) {
          String user = usuariosCadastrados.keys.elementAt(index);
          return Card(
            color: colorCard,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 3,
            child: ListTile(
              leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: colorPrimary.withOpacity(0.2), shape: BoxShape.circle), child: const Icon(Icons.account_circle, color: colorAccent, size: 28)),
              title: Text(user.toUpperCase(), style: const TextStyle(color: colorTextHeader, fontWeight: FontWeight.bold)),
              subtitle: Text("Senha: ${usuariosCadastrados[user]}", style: const TextStyle(color: colorText)),
              trailing: user == "amilcar" ? const Icon(Icons.verified, color: Colors.blue) : IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => usuariosCadastrados.remove(user))),
            ),
          );
        },
      ),
    );
  }
}

// --- APP PRINCIPAL ---
class MestreDaObra360 extends StatefulWidget {
  final String profissional;
  const MestreDaObra360({super.key, required this.profissional});
  @override
  State<MestreDaObra360> createState() => _MestreDaObra360State();
}

class _MestreDaObra360State extends State<MestreDaObra360> {
  final _nome = TextEditingController();
  final _fone = TextEditingController();
  final _end = TextEditingController();
  final _largura = TextEditingController(text: "0");
  final _comprimento = TextEditingController(text: "0");
  final _altura = TextEditingController(text: "0");
  final _tamPiso = TextEditingController(text: "0.60");
  final _obs = TextEditingController();
  
  // Novos campos de preço solicitados
  final _maoObraValor = TextEditingController(text: "0");
  final _precoMilheiro = TextEditingController(text: "0");
  final _precoM2Piso = TextEditingController(text: "0");
  final _precoSacoCimento = TextEditingController(text: "0");

  bool _incluirMao = false;
  String _resumo = "Preencha os dados e clique em 'GERAR CÁLCULOS'";

  void _limparTudo() {
    setState(() {
      _nome.clear(); _fone.clear(); _end.clear(); _obs.clear();
      _largura.text = "0"; _comprimento.text = "0"; _altura.text = "0";
      _tamPiso.text = "0.60"; _maoObraValor.text = "0";
      _precoMilheiro.text = "0"; _precoM2Piso.text = "0"; _precoSacoCimento.text = "0";
      _incluirMao = false;
      _resumo = "Dados apagados. Inicie um novo orçamento.";
    });
  }

  Map<String, dynamic> _calcular() {
    double l = double.tryParse(_largura.text.replaceAll(',', '.')) ?? 0;
    double c = double.tryParse(_comprimento.text.replaceAll(',', '.')) ?? 0;
    double a = double.tryParse(_altura.text.replaceAll(',', '.')) ?? 0;
    double p = double.tryParse(_tamPiso.text.replaceAll(',', '.')) ?? 0.60;
    
    double vMao = double.tryParse(_maoObraValor.text.replaceAll(',', '.')) ?? 0;
    double pMil = double.tryParse(_precoMilheiro.text.replaceAll(',', '.')) ?? 0;
    double pPiso = double.tryParse(_precoM2Piso.text.replaceAll(',', '.')) ?? 0;
    double pCim = double.tryParse(_precoSacoCimento.text.replaceAll(',', '.')) ?? 0;

    double areaPiso = l * c;
    double areaParede = (l + c) * 2 * a;
    int tijolos = (areaParede * 17).ceil();
    int sacosCimento = (areaParede * 5 / 50).ceil();
    
    double totalMateriais = ((tijolos / 1000) * pMil) + (areaPiso * pPiso) + (sacosCimento * pCim);
    double totalMao = _incluirMao ? (areaPiso * vMao) : 0;

    return {
      "areaPiso": areaPiso,
      "tijolos": tijolos,
      "pisos": (p > 0) ? (areaPiso * 1.10 / (p * p)).ceil() : 0,
      "argamassa": (areaPiso / 4).ceil(),
      "rejunte": areaPiso * 0.5,
      "cimento": areaParede * 5,
      "areia": areaParede * 0.02,
      "totalMao": totalMao,
      "totalGeral": totalMateriais + totalMao
    };
  }

  void _enviarWhatsApp() {
    var r = _calcular();
    String msg = "Olá ${_nome.text}, aqui é o ${widget.profissional.toUpperCase()}.\n\n"
        "*ORÇAMENTO MESTRE DA OBRA 360*\n"
        "📍 Local: ${_end.text}\n"
        "📐 Área: ${r['areaPiso'].toStringAsFixed(2)}m²\n"
        "🧱 Tijolos: ${r['tijolos']} un\n"
        "💎 Pisos: ${r['pisos']} un\n"
        "📦 Argamassa: ${r['argamassa']} sacos\n"
        "🏗️ Cimento: ${r['cimento'].toStringAsFixed(0)}kg\n"
        "💰 TOTAL ESTIMADO: R\$ ${r['totalGeral'].toStringAsFixed(2)}\n"
        "📝 Obs: ${_obs.text}";

    String f = _fone.text.replaceAll(RegExp(r'[^0-9]'), '');
    html.window.open("https://wa.me/$f?text=${Uri.encodeComponent(msg)}", '_blank');
  }

  void _gerarPDF() {
    var r = _calcular();
    final htmlContent = """
      <html>
        <head>
          <meta charset="UTF-8">
          <style>
            body { font-family: sans-serif; padding: 30px; color: #333; }
            .header { text-align: center; border-bottom: 2px solid #004D40; margin-bottom: 20px; padding-bottom: 10px; }
            h1 { color: #004D40; margin: 0; }
            .info-table { width: 100%; margin-bottom: 20px; }
            .main-table { width: 100%; border-collapse: collapse; }
            .main-table th { background: #004D40; color: white; padding: 10px; text-align: left; }
            .main-table td { border-bottom: 1px solid #ddd; padding: 10px; }
            .total-box { margin-top: 30px; padding: 20px; background: #e8f5e9; border: 2px solid #00C853; text-align: right; border-radius: 8px; }
          </style>
        </head>
        <body>
          <div class="header"><h1>MESTRE DA OBRA 360</h1><p>Relatório Profissional</p></div>
          <table class="info-table">
            <tr><td><strong>Cliente:</strong> ${_nome.text}</td><td style="text-align:right"><strong>Local:</strong> ${_end.text}</td></tr>
          </table>
          <table class="main-table">
            <thead><tr><th>DESCRIÇÃO</th><th>QUANTIDADE</th></tr></thead>
            <tbody>
              <tr><td>Área Total</td><td>${r['areaPiso'].toStringAsFixed(2)} m²</td></tr>
              <tr><td>Tijolos</td><td>${r['tijolos']} un</td></tr>
              <tr><td>Pisos</td><td>${r['pisos']} un</td></tr>
              <tr><td>Cimento</td><td>${r['cimento'].toStringAsFixed(0)} kg</td></tr>
            </tbody>
          </table>
          <div class="total-box">
            <p>VALOR TOTAL ESTIMADO (MATERIAIS + MÃO DE OBRA)</p>
            <h2 style="color:#004D40; margin:0;">R\$ ${r['totalGeral'].toStringAsFixed(2)}</h2>
          </div>
          <p><strong>OBSERVAÇÕES:</strong> ${_obs.text}</p>
        </body>
      </html>
    """;
    final blob = html.Blob([htmlContent], 'text/html');
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.window.open(url, '_blank');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBackground,
      appBar: AppBar(
        title: const Text("MESTRE DA OBRA 360", style: TextStyle(fontWeight: FontWeight.bold, color: colorTextHeader)),
        backgroundColor: colorCard,
        elevation: 8,
        centerTitle: true,
        iconTheme: const IconThemeData(color: colorTextHeader),
        actions: [
          if (widget.profissional == "amilcar")
            IconButton(icon: const Icon(Icons.settings_suggest_rounded, color: Colors.amber), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const PainelAdm()))),
          IconButton(icon: const Icon(Icons.logout, color: Colors.redAccent), onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const LoginMestreDaObra()))),
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(children: [
          Container(
            color: colorCard,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: const TabBar(
              labelColor: colorAccent,
              unselectedLabelColor: colorText,
              indicatorColor: colorAccent,
              indicatorWeight: 4,
              tabs: [
                Tab(icon: Icon(Icons.person_outline_rounded, size: 22), text: "CLIENTE"),
                Tab(icon: Icon(Icons.architecture_rounded, size: 22), text: "PROJETO"),
                Tab(icon: Icon(Icons.assignment_turned_in_outlined, size: 22), text: "RELATÓRIO"),
              ]
            ),
          ),
          Expanded(child: TabBarView(children: [
            // ABA CLIENTE (Design Original)
            SingleChildScrollView(padding: const EdgeInsets.all(20), child: Card(
              color: colorCard,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
                TextField(controller: _nome, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Nome do Cliente", labelStyle: TextStyle(color: colorText), prefixIcon: Icon(Icons.person, color: colorText))),
                TextField(controller: _fone, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "WhatsApp", labelStyle: TextStyle(color: colorText), prefixIcon: Icon(Icons.phone, color: colorText))),
                TextField(controller: _end, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Endereço da Obra", labelStyle: TextStyle(color: colorText), prefixIcon: Icon(Icons.map, color: colorText))),
              ])),
            )),
            // ABA PROJETO (Design Original + Campos de Preço)
            SingleChildScrollView(padding: const EdgeInsets.all(20), child: Card(
              color: colorCard,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
                Row(children: [
                  Expanded(child: TextField(controller: _largura, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Largura (m)", labelStyle: TextStyle(color: colorText)))),
                  const SizedBox(width: 10),
                  Expanded(child: TextField(controller: _comprimento, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Compr. (m)", labelStyle: TextStyle(color: colorText)))),
                ]),
                const SizedBox(height: 15),
                TextField(controller: _altura, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Altura Parede (m)", labelStyle: TextStyle(color: colorText))),
                
                const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Divider(color: Colors.white10)),
                const Text("PREÇOS DOS MATERIAIS", style: TextStyle(color: colorAccent, fontSize: 12, fontWeight: FontWeight.bold)),
                
                TextField(controller: _precoMilheiro, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Preço Milheiro Tijolo", labelStyle: TextStyle(color: colorText))),
                TextField(controller: _precoM2Piso, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Preço m² do Piso", labelStyle: TextStyle(color: colorText))),
                TextField(controller: _precoSacoCimento, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Preço Saco Cimento", labelStyle: TextStyle(color: colorText))),

                SwitchListTile(title: const Text("Cobrar Mão de Obra?", style: TextStyle(color: colorTextHeader)), value: _incluirMao, activeColor: colorAccent, onChanged: (v) => setState(() => _incluirMao = v)),
                if(_incluirMao) TextField(controller: _maoObraValor, style: const TextStyle(color: colorTextHeader), decoration: const InputDecoration(labelText: "Valor por m² (R\$)", labelStyle: TextStyle(color: colorText))),
                
                TextField(controller: _obs, style: const TextStyle(color: Colors.white), maxLines: 2, decoration: const InputDecoration(labelText: "Observações", labelStyle: TextStyle(color: Colors.white70), prefixIcon: Icon(Icons.edit_note, color: Colors.white70))),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => setState(() {
                    var r = _calcular();
                    _resumo = "👷 PROFISSIONAL: ${widget.profissional.toUpperCase()}\n"
                              "👤 CLIENTE: ${_nome.text}\n"
                              "📊 ÁREA TOTAL: ${r['areaPiso'].toStringAsFixed(2)}m²\n"
                              "💰 TOTAL GERAL: R\$ ${r['totalGeral'].toStringAsFixed(2)}\n"
                              "🧱 TIJOLOS: ${r['tijolos']} un\n"
                              "💎 PISOS: ${r['pisos']} un\n"
                              "🏗️ CIMENTO: ${r['cimento'].toStringAsFixed(0)}kg";
                  }), 
                  style: ElevatedButton.styleFrom(backgroundColor: colorPrimary, minimumSize: const Size(double.infinity, 55), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: const Text("GERAR CÁLCULOS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))
                ),
              ])),
            )),
            // ABA RELATÓRIO (Design Original)
            Padding(padding: const EdgeInsets.all(20), child: Column(children: [
              Expanded(child: Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: colorCard, borderRadius: BorderRadius.circular(15)), child: SingleChildScrollView(child: Text(_resumo, style: const TextStyle(color: colorTextHeader, fontSize: 16, height: 1.6))))),
              const SizedBox(height: 10),
              ElevatedButton.icon(onPressed: _enviarWhatsApp, icon: const Icon(Icons.send), label: const Text("ENVIAR WHATSAPP"), style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 55))),
              const SizedBox(height: 10),
              ElevatedButton.icon(onPressed: _gerarPDF, icon: const Icon(Icons.print_rounded), label: const Text("VER PDF"), style: ElevatedButton.styleFrom(backgroundColor: Colors.red[700], foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 55))),
              const SizedBox(height: 10),
              ElevatedButton.icon(onPressed: _limparTudo, icon: const Icon(Icons.delete_forever), label: const Text("APAGAR TUDO"), style: ElevatedButton.styleFrom(backgroundColor: Colors.red[900], foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50))),
            ])),
          ]))
        ]),
      ),
    );
  }
}