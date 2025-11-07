# 🚀 COMECE AQUI - Deploy Movimento Voz

> **Guia Rápido para Naty (ADNexpert)**

---

## ⚡ Caminho Mais Rápido (15 minutos)

### **Execute apenas 3 comandos:**

```bash
# 1️⃣ Entre no diretório do projeto
cd /home/user/flutter_app

# 2️⃣ Execute o script automático
./DEPLOY_AUTOMATICO.sh

# 3️⃣ Siga as instruções na tela
```

**Pronto!** O script vai fazer quase tudo automaticamente. 🎉

---

## 📋 O Que Você Precisa Fazer Manualmente

Após executar o script, você precisa:

### **1. Criar Repositório no GitHub** (2 min)
- Acesse: https://github.com/new
- Nome: `movimento-voz`
- Público ✅
- Create repository

### **2. Autenticar o Push** (quando pedir)
- Use Personal Access Token: https://github.com/settings/tokens
- Ou autentique via navegador

### **3. Ativar GitHub Pages** (2 min)
- Vá em: https://github.com/ADNexpert/movimento-voz/settings/pages
- Source: `gh-pages` branch
- Custom domain: `app.movimentovoz.com.br`
- Save

### **4. Configurar DNS** (5 min)
- Acesse: https://registro.br
- Adicione CNAME:
  - **Host**: `app`
  - **Destino**: `adnexpert.github.io.`

**Aguarde**: 15 min - 2 horas para DNS propagar

---

## 🛡️ Seu Site Atual Está Seguro?

### **SIM! 100% Seguro! ✅**

```
ANTES (agora):
├── www.movimentovoz.com.br → Hostinger ✅
└── movimentovoz.com.br → Hostinger ✅

DEPOIS (após configurar):
├── www.movimentovoz.com.br → Hostinger ✅ (continua igual!)
├── movimentovoz.com.br → Hostinger ✅ (continua igual!)
└── app.movimentovoz.com.br → GitHub Pages 🆕 (novo!)
```

**Cada subdomínio é independente - adicionar `app` não mexe em `www`!**

---

## 📊 Linha do Tempo

```
Agora ────────────► 15 min depois ────────► 2 horas depois ────────► Final
   │                      │                        │                    │
   │                      │                        │                    │
Executar            Push GitHub            DNS propagando        Site no ar!
script          Actions rodando           Aguardar...      app.movimentovoz.com.br
```

---

## 📚 Documentação Disponível

| Arquivo | Para Que Serve |
|---------|----------------|
| **COMECE_AQUI.md** | ← Você está aqui! Início rápido |
| **README_DEPLOY.md** | Resumo de 3 passos simples |
| **DEPLOY_AUTOMATICO.sh** | Script que faz tudo automaticamente |
| **GUIA_COMPLETO_DEPLOYMENT.md** | Guia detalhado completo |
| **CONFIGURAR_DNS_REGISTRO_BR.md** | Passo a passo DNS com prints |

**Recomendação**: Comece pelo script automático, depois consulte os guias se precisar!

---

## 🎯 Checklist Executivo

Marque conforme avança:

- [ ] **5 min** - Executei `./DEPLOY_AUTOMATICO.sh`
- [ ] **2 min** - Criei repositório `movimento-voz` no GitHub
- [ ] **3 min** - Fiz push do código (autentiquei)
- [ ] **2 min** - Ativei GitHub Pages no repositório
- [ ] **5 min** - Configurei CNAME no Registro.br
- [ ] **3 min** - Aguardei GitHub Actions completar ✅
- [ ] **2 hrs** - Aguardei DNS propagar
- [ ] **1 min** - Testei `https://app.movimentovoz.com.br` ✅

**Total**: 15 min trabalho + 2-3 horas aguardando (automático)

---

## 🚨 Precisa de Ajuda?

### **Problema 1**: Script não executa
```bash
# Dar permissão
chmod +x DEPLOY_AUTOMATICO.sh
./DEPLOY_AUTOMATICO.sh
```

### **Problema 2**: Push falha
- Use Personal Access Token: https://github.com/settings/tokens
- Marque: `repo`, `workflow`
- Use o token como senha

### **Problema 3**: DNS não funciona após 24h
- Consulte: `CONFIGURAR_DNS_REGISTRO_BR.md`
- Verifique em: https://dnschecker.org

---

## ⏭️ Próximo Passo

**Execute agora:**

```bash
cd /home/user/flutter_app && ./DEPLOY_AUTOMATICO.sh
```

**O script vai guiar você pelo resto! 🚀**

---

## 🎉 Resultado Final

Seu aplicativo estará disponível em:

**🌐 https://app.movimentovoz.com.br**

E seus sites atuais continuarão funcionando normalmente:

- ✅ https://www.movimentovoz.com.br (Hostinger)
- ✅ https://movimentovoz.com.br (Hostinger)

**Tudo funcionando simultaneamente! 🎊**
