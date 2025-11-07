import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class RightsInfoScreen extends StatelessWidget {
  const RightsInfoScreen({super.key});

  Future<void> _openUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (kDebugMode) {
        debugPrint('Não foi possível abrir o link');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const marsala = Color(0xFF8B4F5B);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Seus Direitos'),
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
                    Icons.gavel_rounded,
                    color: marsala,
                    size: 56,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Conheça seus direitos',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: marsala,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Você tem proteção garantida por lei',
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
            
            // Lei Maria da Penha
            _buildLawSection(
              title: 'Lei Maria da Penha',
              subtitle: 'Lei 11.340/2006',
              description: 'Proteção contra violência doméstica e familiar',
              rights: [
                'Direito a medidas protetivas de urgência',
                'Afastamento do agressor do lar',
                'Proteção policial quando necessário',
                'Proibição de contato do agressor',
                'Atendimento preferencial nos serviços públicos',
                'Acompanhamento psicológico e jurídico gratuito',
              ],
              icon: Icons.shield_rounded,
              marsala: marsala,
            ),
            
            const SizedBox(height: 20),
            
            // Tipos de Violência
            _buildLawSection(
              title: 'Tipos de Violência',
              subtitle: 'Lei Maria da Penha',
              description: 'Reconheça as formas de violência',
              rights: [
                'Física: agressões corporais de qualquer natureza',
                'Psicológica: ameaças, humilhações, manipulação',
                'Sexual: qualquer ato sexual sem consentimento',
                'Patrimonial: controle ou destruição de bens',
                'Moral: calúnia, difamação, injúria',
              ],
              icon: Icons.info_rounded,
              marsala: marsala,
            ),
            
            const SizedBox(height: 20),
            
            // Medidas Protetivas
            _buildLawSection(
              title: 'Medidas Protetivas de Urgência',
              subtitle: 'Como funciona',
              description: 'Proteção imediata garantida por lei',
              rights: [
                'Solicitadas na delegacia ou diretamente ao juiz',
                'Podem ser concedidas em até 48 horas',
                'Não precisa de advogado para solicitar',
                'Válidas em todo território nacional',
                'Descumprimento pode gerar prisão do agressor',
                'Podem incluir pensão alimentícia provisória',
              ],
              icon: Icons.emergency_rounded,
              marsala: marsala,
            ),
            
            const SizedBox(height: 20),
            
            // Direitos da Criança
            _buildLawSection(
              title: 'Estatuto da Criança e do Adolescente',
              subtitle: 'ECA - Lei 8.069/1990',
              description: 'Proteção de crianças e adolescentes',
              rights: [
                'Direito à vida e à saúde',
                'Direito à liberdade, respeito e dignidade',
                'Proteção contra toda forma de violência',
                'Denúncia obrigatória de casos de abuso',
                'Atendimento prioritário nos serviços públicos',
                'Direito a família substituta quando necessário',
              ],
              icon: Icons.child_care_rounded,
              marsala: marsala,
            ),
            
            const SizedBox(height: 32),
            
            // Linha divisória
            Container(
              height: 1,
              color: marsala.withValues(alpha: 0.3),
            ),
            
            const SizedBox(height: 24),
            
            // Links Úteis
            Text(
              'Mais Informações',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: marsala,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              width: 50,
              color: marsala,
            ),
            const SizedBox(height: 20),
            
            _buildLinkCard(
              title: 'Lei Maria da Penha (Texto Completo)',
              url: 'https://www.planalto.gov.br/ccivil_03/_ato2004-2006/2006/lei/l11340.htm',
              icon: Icons.article_rounded,
              marsala: marsala,
            ),
            
            const SizedBox(height: 12),
            
            _buildLinkCard(
              title: 'Estatuto da Criança e do Adolescente',
              url: 'https://www.planalto.gov.br/ccivil_03/leis/l8069.htm',
              icon: Icons.article_rounded,
              marsala: marsala,
            ),
            
            const SizedBox(height: 32),
            
            // Card de Orientação Final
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
                    Icons.favorite_rounded,
                    color: marsala,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Você merece respeito',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: marsala,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Nenhuma forma de violência é aceitável. Busque ajuda e denuncie. Você tem o direito de viver com dignidade e segurança.',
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

  Widget _buildLawSection({
    required String title,
    required String subtitle,
    required String description,
    required List<String> rights,
    required IconData icon,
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
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: marsala,
                      ),
                    ),
                    Text(
                      subtitle,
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
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 1,
            color: marsala.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 16),
          ...rights.map((right) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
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
                    right,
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

  Widget _buildLinkCard({
    required String title,
    required String url,
    required IconData icon,
    required Color marsala,
  }) {
    return InkWell(
      onTap: () => _openUrl(url),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: marsala.withValues(alpha: 0.5), width: 1),
        ),
        child: Row(
          children: [
            Icon(icon, color: marsala, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: marsala,
                ),
              ),
            ),
            Icon(
              Icons.open_in_new_rounded,
              color: marsala,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
