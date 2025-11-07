import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class ChatSupportScreen extends StatelessWidget {
  const ChatSupportScreen({super.key});

  // Número do WhatsApp Business - Movimento Voz
  // Formato: 55 (Brasil) + 65 (Mato Grosso) + 999403719
  static const String whatsappNumber = '5565999403719';

  Future<void> _openWhatsApp(BuildContext context) async {
    // Mensagem pré-definida para iniciar a conversa
    const message = 'Olá! Preciso de ajuda através do app Movimento Voz.';
    
    final Uri whatsappUrl = Uri.parse(
      'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}'
    );

    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Não foi possível abrir o WhatsApp'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Erro ao abrir WhatsApp: $e');
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Erro ao abrir o WhatsApp'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const marsala = Color(0xFF8B4F5B);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Atendimento WhatsApp'),
        backgroundColor: Colors.white,
        foregroundColor: marsala,
        elevation: 0,
        iconTheme: const IconThemeData(color: marsala),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: marsala.withValues(alpha: 0.3),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            
            // Ícone WhatsApp
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                border: Border.all(color: marsala, width: 2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.chat_rounded,
                size: 80,
                color: marsala,
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Título
            Text(
              'Atendimento por IA',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: marsala,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Linha divisória
            Container(
              height: 2,
              width: 80,
              color: marsala,
            ),
            
            const SizedBox(height: 24),
            
            // Descrição
            Text(
              'Converse com nossa assistente virtual disponível 24 horas por dia, 7 dias por semana.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                height: 1.5,
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Card de recursos
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: marsala.withValues(alpha: 0.3), width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nossa IA pode ajudar com:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: marsala,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildFeatureItem(
                    icon: Icons.info_rounded,
                    text: 'Informações sobre direitos e leis',
                    marsala: marsala,
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    icon: Icons.location_on_rounded,
                    text: 'Indicação de locais de apoio próximos',
                    marsala: marsala,
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    icon: Icons.phone_rounded,
                    text: 'Orientações sobre contatos de emergência',
                    marsala: marsala,
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    icon: Icons.support_agent_rounded,
                    text: 'Suporte emocional e encaminhamento',
                    marsala: marsala,
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    icon: Icons.security_rounded,
                    text: 'Orientações sobre medidas protetivas',
                    marsala: marsala,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Botão WhatsApp
            InkWell(
              onTap: () => _openWhatsApp(context),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: marsala,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: marsala, width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.chat_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Iniciar Conversa',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Informação de privacidade
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: marsala.withValues(alpha: 0.3), width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lock_rounded,
                    color: marsala,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Privacidade e Segurança',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: marsala,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Suas conversas são privadas e criptografadas. Nunca compartilhamos suas informações sem seu consentimento.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Aviso importante
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: marsala, width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_rounded,
                    color: marsala,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Em caso de emergência',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: marsala,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Se você está em perigo imediato, ligue para 190 (Polícia Militar) ou 180 (Central da Mulher).',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String text,
    required Color marsala,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: marsala,
          size: 22,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
