import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/sleep_controller.dart';
import '../constants.dart';

class InputView extends StatefulWidget {
  const InputView({super.key});

  @override
  State<InputView> createState() => _InputViewState();
}

class _InputViewState extends State<InputView> {
  
  final TextEditingController _heuresController = TextEditingController();
  bool? _bienDormi;
  String? _validationMessage;
  
  @override
  void dispose() {
    _heuresController.dispose();
    super.dispose();
  }
  
  Future<void> _handleSave() async {
    // Validation
    if (_heuresController.text.isEmpty) {
      setState(() {
        _validationMessage = "⚠️ Entre le nombre d'heures";
      });
      return;
    }
    
    final double? heures = double.tryParse(_heuresController.text);
    if (heures == null || heures <= 0 || heures > 24) {
      setState(() {
        _validationMessage = "⚠️ Entre un nombre valide (0-24)";
      });
      return;
    }
    
    if (_bienDormi == null) {
      setState(() {
        _validationMessage = "⚠️ Choisis Oui ou Non";
      });
      return;
    }
    
    // Sauvegarder
    final controller = Provider.of<SleepController>(context, listen: false);
    
    await controller.saveSleep(
      heures: heures,
      bienDormi: _bienDormi!,
    );
    
    // Message de succès simple
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("✅ Enregistré !"),
          content: const Text(
            "Ta nuit a été enregistrée avec succès.\n\n"
            "Les données sont prêtes pour l'analyse par l'IA."
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<SleepController>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Enregistrer ma nuit"),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            const SizedBox(height: 20),
            
            const Text(
              dailyQuestion,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 16),
            
            TextField(
              controller: _heuresController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ex: 7.5",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixText: "heures",
              ),
            ),
            
            const SizedBox(height: 32),
            
            const Text(
              "As-tu bien dormi ?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 16),
            
            RadioListTile<bool>(
              title: const Text("Oui 😴"),
              value: true,
              groupValue: _bienDormi,
              onChanged: (value) {
                setState(() {
                  _bienDormi = value;
                });
              },
            ),
            
            RadioListTile<bool>(
              title: const Text("Non 😔"),
              value: false,
              groupValue: _bienDormi,
              onChanged: (value) {
                setState(() {
                  _bienDormi = value;
                });
              },
            ),
            
            const SizedBox(height: 24),
            
            if (_validationMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  _validationMessage!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            
            ElevatedButton(
              onPressed: controller.isLoading ? null : _handleSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: controller.isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Enregistrer",
                      style: TextStyle(fontSize: 18),
                    ),
            ),
            
          ],
        ),
      ),
    );
  }
}