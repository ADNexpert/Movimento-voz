import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportLocationsScreen extends StatelessWidget {
  const SupportLocationsScreen({super.key});

  Future<void> _openMaps(String query) async {
    final Uri mapsUrl = Uri.parse('https://www.google.com/maps/search/$query');
    if (await canLaunchUrl(mapsUrl)) {
      await launchUrl(mapsUrl, mode: LaunchMode.externalApplication);
    } else {
      if (kDebugMode) {
        debugPrint('Não foi possível abrir o mapa');
      }
    }
  }

  Future<void> _makeCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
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
    const marsala = Color(0xFF8B4F5B);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Locais de Apoio'),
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            
            // Header
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    color: marsala,
                    size: 56,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Encontre ajuda próxima a você',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: marsala,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Locais seguros e especializados',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 2,
                    width: 80,
                    color: marsala,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Casas de Acolhimento
            _buildLocationCard(
              icon: Icons.home_rounded,
              title: 'Casas de Acolhimento',
              description: 'Abrigos temporários seguros',
              features: [
                'Proteção e acolhimento 24 horas',
                'Alimentação e higiene garantidas',
                'Acompanhamento psicológico',
                'Orientação jurídica',
                'Sigilo absoluto do endereço',
              ],
              actionText: 'Buscar casas próximas',
              onTap: () => _openMaps('casa+de+acolhimento+mulher'),
              marsala: marsala,
            ),
            
            const SizedBox(height: 16),
            
            // CRAS
            _buildLocationCard(
              icon: Icons.account_balance_rounded,
              title: 'CRAS',
              description: 'Centro de Referência de Assistência Social',
              features: [
                'Atendimento social e psicológico',
                'Orientação sobre benefícios sociais',
                'Encaminhamento para serviços especializados',
                'Programas de apoio familiar',
                'Grupos de apoio e fortalecimento',
              ],
              actionText: 'Encontrar CRAS',
              onTap: () => _openMaps('CRAS'),
              marsala: marsala,
            ),
            
            const SizedBox(height: 16),
            
            // CREAS
            _buildLocationCard(
              icon: Icons.security_rounded,
              title: 'CREAS',
              description: 'Centro Especializado de Assistência Social',
              features: [
                'Atendimento a vítimas de violência',
                'Acompanhamento especializado',
                'Proteção social especial',
                'Orientação e encaminhamento jurídico',
                'Trabalho em rede de proteção',
              ],
              actionText: 'Localizar CREAS',
              onTap: () => _openMaps('CREAS'),
              marsala: marsala,
            ),
            
            const SizedBox(height: 16),
            
            // Defensoria Pública
            _buildLocationCard(
              icon: Icons.gavel_rounded,
              title: 'Defensoria Pública',
              description: 'Assistência jurídica gratuita',
              features: [
                'Orientação jurídica sem custos',
                'Solicitação de medidas protetivas',
                'Acompanhamento de processos',
                'Defesa dos seus direitos',
                'Atendimento prioritário',
              ],
              actionText: 'Encontrar Defensoria',
              onTap: () => _openMaps('Defensoria+Pública'),
              marsala: marsala,
            ),
            
            const SizedBox(height: 16),
            
            // CRAM
            _buildLocationCard(
              icon: Icons.favorite_rounded,
              title: 'CRAM',
              description: 'Centro de Referência de Atendimento à Mulher',
              features: [
                'Acolhimento humanizado',
                'Atendimento psicológico',
                'Orientação social e jurídica',
                'Grupos de apoio e empoderamento',
                'Articulação com rede de proteção',
              ],
              actionText: 'Buscar CRAM',
              onTap: () => _openMaps('CRAM+mulher'),
              marsala: marsala,
            ),
            
            const SizedBox(height: 32),
            
            // Linha divisória
            Container(
              height: 1,
              color: marsala.withValues(alpha: 0.3),
            ),
            
            const SizedBox(height: 24),
            
            // Card de orientação
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: marsala.withValues(alpha: 0.5), width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_rounded,
                    color: marsala,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dica Importante',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: marsala,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Todos esses serviços são GRATUITOS e têm como objetivo ajudar você. Não hesite em procurar apoio!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Botão Central 180
            InkWell(
              onTap: () => _makeCall('180'),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: marsala,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: marsala, width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.phone_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Ligar para Central 180',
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
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard({
    required IconData icon,
    required String title,
    required String description,
    required List<String> features,
    required String actionText,
    required VoidCallback onTap,
    required Color marsala,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: marsala, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: marsala, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: marsala,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 1,
            color: marsala.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 16),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 3),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: marsala,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    feature,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onTap,
              icon: Icon(Icons.map_rounded, size: 18, color: marsala),
              label: Text(actionText),
              style: OutlinedButton.styleFrom(
                foregroundColor: marsala,
                side: BorderSide(color: marsala, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
