import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../domain/entities/api_key_config.dart';
import '../bloc/settings_bloc.dart';
import '../bloc/settings_event.dart';
import '../bloc/settings_state.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  AiProvider _selectedProvider = AiProvider.deepseek;
  final _keyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings (Paramètres)'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          if (state is SettingsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is SettingsError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          }
          
          final configs = (state is SettingsLoaded) ? state.configs : <ApiKeyConfig>[];

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('API Keys Configuration', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Add your AI provider keys. They are stored securely on your machine.', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 24),
                
                // Formulaire d'ajout
                ShadCard(
                  child: Column(
                    children: [
                      ShadSelect<AiProvider>(
                        placeholder: const Text('Select AI Provider'),
                        options: AiProvider.values.map((p) => ShadOption(value: p, child: Text(p.name.toUpperCase()))).toList(),
                        selectedOptionBuilder: (context, value) => Text(value.name.toUpperCase()),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedProvider = val);
                        },
                      ),
                      const SizedBox(height: 16),
                      ShadInput(
                        controller: _keyController,
                        placeholder: const Text('sk-...'),
                        obscureText: true,
                      ),
                      const SizedBox(height: 16),
                      ShadButton(
                        onPressed: () {
                          if (_keyController.text.isNotEmpty) {
                            context.read<SettingsBloc>().add(SaveApiKeyEvent(
                              ApiKeyConfig(provider: _selectedProvider, apiKey: _keyController.text)
                            ));
                            _keyController.clear();
                          }
                        },
                        child: const Text('Save Key'),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                const Text('Configured Keys:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                
                // Liste des clés sauvegardées
                Expanded(
                  child: ListView.builder(
                    itemCount: configs.length,
                    itemBuilder: (context, index) {
                      final config = configs[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: ShadCard(
                          child: ListTile(
                            leading: const Icon(Icons.key),
                            title: Text(config.provider.name.toUpperCase()),
                            subtitle: Text('••••••••${config.apiKey.length > 4 ? config.apiKey.substring(config.apiKey.length - 4) : ''}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                // Note: To implement delete, add a DeleteApiKeyEvent
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}