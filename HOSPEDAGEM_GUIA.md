# 🌐 Guia Completo de Hospedagem - Movimento Voz

## 📋 Opções de Hospedagem

### ⭐ Opção 1: GitHub Pages (RECOMENDADA)
**100% Gratuito | URL Personalizada | HTTPS Automático**

#### Passo a Passo:

**1. Criar Repositório no GitHub:**
- Acesse: https://github.com/new
- Nome do repositório: `movimento-voz`
- Público ou Privado (ambos funcionam)
- Clique em "Create repository"

**2. Conectar e Enviar Código:**
```bash
cd /home/user/flutter_app
git remote add origin https://github.com/SEU-USUARIO/movimento-voz.git
git push -u origin main
```

**3. Deploy Automático:**
```bash
./deploy_github_pages.sh
```

**4. Configurar GitHub Pages:**
- Vá em: Settings > Pages
- Source: Deploy from a branch
- Branch: `gh-pages` / `(root)`
- Clique em Save

**5. Acessar seu App:**
- URL: `https://SEU-USUARIO.github.io/movimento-voz/`

#### URL Personalizada (Domínio Próprio):

**Se você tem um domínio (ex: movimentovoz.com.br):**

1. No painel do seu domínio (Registro.br, GoDaddy, etc):
   - Adicione registro CNAME: `www` → `SEU-USUARIO.github.io`
   - Adicione registros A para apex domain:
     ```
     185.199.108.153
     185.199.109.153
     185.199.110.153
     185.199.111.153
     ```

2. No GitHub:
   - Settings > Pages > Custom domain
   - Digite: `movimentovoz.com.br`
   - Save

3. Aguarde propagação DNS (até 24h)

---

### 🚀 Opção 2: Vercel (Rápido e Fácil)
**Gratuito | Deploy Automático | SSL Grátis**

#### Passo a Passo:

1. **Criar conta:** https://vercel.com
2. **Importar projeto:**
   - New Project > Import Git Repository
   - Conecte com GitHub
   - Selecione repositório `movimento-voz`
3. **Configurar Build:**
   - Framework Preset: Other
   - Build Command: `flutter build web --release`
   - Output Directory: `build/web`
4. **Deploy:** Clique em Deploy

**URL:** `movimento-voz.vercel.app`

**Domínio Personalizado:**
- Settings > Domains
- Add Domain: `movimentovoz.com.br`

---

### ☁️ Opção 3: Firebase Hosting
**Gratuito | Google Cloud | Rápido**

#### Passo a Passo:

1. **Instalar Firebase CLI:**
```bash
npm install -g firebase-tools
```

2. **Login:**
```bash
firebase login
```

3. **Inicializar:**
```bash
cd /home/user/flutter_app
firebase init hosting
```

4. **Configurar:**
- Public directory: `build/web`
- Single-page app: Yes
- Overwrites: No

5. **Deploy:**
```bash
flutter build web --release
firebase deploy
```

**URL:** `movimento-voz.web.app`

**Domínio Personalizado:**
```bash
firebase hosting:sites:create movimentovoz
```

---

### 🎯 Opção 4: Netlify
**Gratuito | Drag & Drop | SSL Grátis**

#### Passo a Passo Rápido:

1. **Acesse:** https://app.netlify.com/drop
2. **Build local:**
```bash
cd /home/user/flutter_app
flutter build web --release
```
3. **Arraste pasta:** `build/web` para Netlify
4. **Pronto!**

**URL:** `nome-aleatorio.netlify.app`

**Trocar URL:**
- Site settings > Change site name
- Ou adicionar domínio personalizado

---

### 💰 Comparação de Opções:

| Opção | Custo | Velocidade | Domínio Grátis | Facilidade |
|-------|-------|------------|----------------|------------|
| GitHub Pages | 🟢 Grátis | ⚡ Rápido | ✅ username.github.io | ⭐⭐⭐⭐ |
| Vercel | 🟢 Grátis | ⚡⚡ Muito Rápido | ✅ projeto.vercel.app | ⭐⭐⭐⭐⭐ |
| Firebase | 🟢 Grátis | ⚡⚡ Muito Rápido | ✅ projeto.web.app | ⭐⭐⭐ |
| Netlify | 🟢 Grátis | ⚡⚡ Muito Rápido | ✅ projeto.netlify.app | ⭐⭐⭐⭐⭐ |

---

## 🔧 Atualizar Aplicativo (Após Mudanças)

### GitHub Pages:
```bash
cd /home/user/flutter_app
git add .
git commit -m "Atualização do app"
git push origin main
./deploy_github_pages.sh
```

### Vercel:
```bash
git push origin main
# Deploy automático!
```

### Firebase:
```bash
flutter build web --release
firebase deploy
```

### Netlify:
```bash
flutter build web --release
# Arraste build/web novamente ou use Netlify CLI
```

---

## 🎨 Dica: URL Curta e Amigável

Se você não tem domínio próprio, use serviços gratuitos:

1. **Freenom** (domínios .tk, .ml, .ga grátis)
2. **DuckDNS** (subdomínios gratuitos)
3. **Bitly** (encurtador de links)

---

## 📞 Suporte

Qualquer dúvida sobre hospedagem, me avise!

**Recomendação Final:** Use **Vercel** ou **GitHub Pages** - são as mais fáceis e confiáveis!
