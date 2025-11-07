import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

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
        title: const Text('Contatos de Emergência'),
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
            
            // Título da seção
            Text(
              'Números de Emergência',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: marsala,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              width: 60,
              color: marsala,
            ),
            const SizedBox(height: 24),
            
            // Contatos principais
            _buildEmergencyCard(
              icon: Icons.local_police_rounded,
              title: 'Polícia Militar',
              number: '190',
              description: 'Para emergências imediatas e situações de risco',
              marsala: marsala,
            ),
            const SizedBox(height: 16),
            
            _buildEmergencyCard(
              icon: Icons.support_agent_rounded,
              title: 'Central de Atendimento à Mulher',
              number: '180',
              description: 'Orientação e denúncia de violência (24h)',
              marsala: marsala,
            ),
            const SizedBox(height: 16),
            
            _buildEmergencyCard(
              icon: Icons.local_hospital_rounded,
              title: 'SAMU',
              number: '192',
              description: 'Emergências médicas',
              marsala: marsala,
            ),
            const SizedBox(height: 16),
            
            _buildEmergencyCard(
              icon: Icons.phone_rounded,
              title: 'Disque Direitos Humanos',
              number: '100',
              description: 'Denúncias de violações',
              marsala: marsala,
            ),
            
            const SizedBox(height: 40),
            
            // Linha divisória
            Container(
              height: 1,
              color: marsala.withValues(alpha: 0.3),
            ),
            
            const SizedBox(height: 32),
            
            // Seção de Delegacias
            Text(
              'Delegacias Especializadas',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: marsala,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              width: 60,
              color: marsala,
            ),
            const SizedBox(height: 24),
            
            _buildInfoCard(
              icon: Icons.shield_rounded,
              title: 'Delegacia da Mulher (DEAM)',
              description: 'Atendimento especializado para mulheres vítimas de violência.',
              items: [
                'Registro de boletim de ocorrência',
                'Solicitação de medidas protetivas',
                'Acompanhamento psicológico e jurídico',
              ],
              marsala: marsala,
            ),
            const SizedBox(height: 16),
            
            _buildInfoCard(
              icon: Icons.child_care_rounded,
              title: 'Delegacia de Proteção à Criança',
              description: 'Atendimento para casos de violência contra crianças.',
              items: [
                'Denúncia de abusos e maus-tratos',
                'Proteção de menores em situação de risco',
                'Acompanhamento especializado',
              ],
              marsala: marsala,
            ),
            
            const SizedBox(height: 32),
            
            // Card de orientação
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
                    Icons.info_rounded,
                    color: marsala,
                    size: 28,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Importante',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: marsala,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Em caso de risco iminente, ligue imediatamente para o 190. Você tem direito a proteção.',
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
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyCard({
    required IconData icon,
    required String title,
    required String number,
    required String description,
    required Color marsala,
  }) {
    return InkWell(
      onTap: () => _makeCall(number),
      borderRadius: BorderRadius.circular(12),
      child: Container(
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
                Icon(icon, color: marsala, size: 32),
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
                        number,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: marsala,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.phone_rounded, color: marsala, size: 28),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 1,
              color: marsala.withValues(alpha: 0.2),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
    required List<String> items,
    required Color marsala,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: marsala.withValues(alpha: 0.5), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: marsala, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: marsala,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 1,
            color: marsala.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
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
                    item,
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
        ],
      ),
    );
  }
}
