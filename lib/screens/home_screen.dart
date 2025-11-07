import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _makeEmergencyCall() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: '190');
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      if (kDebugMode) {
        debugPrint('Não foi possível fazer a ligação');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Cor Marsala principal
    const marsala = Color(0xFF8B4F5B);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                
                // Logo
                Image.asset(
                  'assets/images/logo_white.png',
                  height: 150,
                ),
                
                const SizedBox(height: 24),
                
                // Linha divisória Marsala
                Container(
                  height: 2,
                  width: 80,
                  color: marsala,
                ),
                
                const SizedBox(height: 24),
                
                // Mensagem de boas-vindas
                const Text(
                  'Você não está sozinha',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: marsala,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                
                const SizedBox(height: 12),
                
                Text(
                  'Estamos aqui para apoiar você',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Botão SOS de Emergência - Destaque em Marsala
                GestureDetector(
                  onTap: _makeEmergencyCall,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                    decoration: BoxDecoration(
                      color: marsala,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: marsala, width: 2),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.emergency,
                          size: 56,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'EMERGÊNCIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Toque para ligar 190',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Linha divisória Marsala
                Container(
                  height: 1,
                  width: double.infinity,
                  color: marsala.withValues(alpha: 0.3),
                ),
                
                const SizedBox(height: 32),
                
                // Menu de opções
                _buildMenuItem(
                  context,
                  icon: Icons.phone_in_talk_rounded,
                  title: 'Contatos de Emergência',
                  subtitle: '190, 180, Delegacias e mais',
                  route: '/emergency',
                  marsala: marsala,
                ),
                
                const SizedBox(height: 20),
                
                _buildMenuItem(
                  context,
                  icon: Icons.gavel_rounded,
                  title: 'Seus Direitos',
                  subtitle: 'Informações legais e proteção',
                  route: '/rights',
                  marsala: marsala,
                ),
                
                const SizedBox(height: 20),
                
                _buildMenuItem(
                  context,
                  icon: Icons.location_on_rounded,
                  title: 'Locais de Apoio',
                  subtitle: 'Casas de acolhimento e ajuda',
                  route: '/support',
                  marsala: marsala,
                ),
                
                const SizedBox(height: 20),
                
                _buildMenuItem(
                  context,
                  icon: Icons.chat_rounded,
                  title: 'Atendimento por IA',
                  subtitle: 'Converse no WhatsApp 24h',
                  route: '/chat',
                  marsala: marsala,
                ),
                
                const SizedBox(height: 40),
                
                // Linha divisória Marsala
                Container(
                  height: 1,
                  width: double.infinity,
                  color: marsala.withValues(alpha: 0.3),
                ),
                
                const SizedBox(height: 24),
                
                // Mensagem de apoio
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: marsala.withValues(alpha: 0.3), width: 1),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.favorite_rounded,
                        color: marsala,
                        size: 28,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'Você merece ser ouvida, respeitada e protegida.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String route,
    required Color marsala,
  }) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: marsala, width: 1.5),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: marsala,
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: marsala,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: marsala,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
