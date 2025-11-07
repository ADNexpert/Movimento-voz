# 🚀 Movimento Voz - Deploy Rápido

## ℹ️ Informações do Projeto

- **👤 Usuário GitHub**: `ADNexpert`
- **📦 Repositório**: `movimento-voz`
- **🌐 URL Final**: `https://app.movimentovoz.com.br`
- **🔗 GitHub Pages**: `https://adnexpert.github.io/movimento-voz/`

---

## ✅ Garantia de Segurança DNS

### Seu Site Atual Está Seguro! 🛡️

| Domínio | Status | Servidor |
|---------|--------|----------|
| ✅ `www.movimentovoz.com.br` | **Continua no Hostinger** | Não será afetado |
| ✅ `movimentovoz.com.br` | **Continua no Hostinger** | Não será afetado |
| 🆕 `app.movimentovoz.com.br` | **GitHub Pages (NOVO)** | Aplicativo Flutter |

**💡 Cada subdomínio é independente - adicionar `app` não afeta `www`!**

---

## 🎯 Deploy em 3 Passos Simples

### ✨ **OPÇÃO 1: Script Automático (Mais Fácil)**

```bash
cd /home/user/flutter_app
./DEPLOY_AUTOMATICO.sh
```

O script vai:
1. ✅ Configurar Git automaticamente
2. ✅ Adicionar remote do GitHub
3. ✅ Verificar arquivos de deployment
4. ✅ Criar commit
5. ✅ Fazer push para GitHub
6. ✅ Mostrar próximos passos

---

### 📝 **OPÇÃO 2: Manual (Passo a Passo)**

#### **1. Criar Repositório no GitHub** (⏱️ 2 minutos)

1. Acesse: https://github.com/ADNexpert
2. Clique em **"New repository"**
3. Configure:
   - **Nome**: `movimento-voz`
   - **Visibilidade**: Public ✅
   - **NÃO** adicione README/gitignore/license
4. Clique em **"Create repository"**

#### **2. Enviar Código** (⏱️ 3 minutos)

```bash
cd /home/user/flutter_app

# Conectar ao GitHub
git remote add origin https://github.com/ADNexpert/movimento-voz.git

# Enviar código
git add .
git commit -m "Deploy inicial - Aplicativo Movimento Voz"
git push -u origin main --force
```

**🔐 Autenticação**: Use Personal Access Token se pedir senha
- Gere em: https://github.com/settings/tokens
- Marque: `repo`, `workflow`

#### **3. Ativar GitHub Pages** (⏱️ 2 minutos)

1. Vá em: https://github.com/ADNexpert/movimento-voz/settings/pages
2. Configure:
   - **Source**: Branch `gh-pages` / `(root)`
   - **Custom domain**: `app.movimentovoz.com.br`
   - Marque: ✅ **Enforce HTTPS**
3. Salve

---

## 🌐 Configurar DNS no Registro.br (⏱️ 5 minutos)

### Passo a Passo:

1. **Acesse**: https://registro.br
2. **Login** → Meus Domínios → `movimentovoz.com.br`
3. **Editar Zona DNS** → **Adicionar Registro**

### Configuração:

```
┌─────────────────────────────────────────┐
│  TIPO:    CNAME                         │
│  HOST:    app                           │
│  DESTINO: adnexpert.github.io.          │
│  TTL:     3600                          │
└─────────────────────────────────────────┘
```

**⚠️ IMPORTANTE**: 
- Digite apenas `app` no campo HOST (não `app.movimentovoz.com.br`)
- Inclua o ponto final: `adnexpert.github.io.`

4. **Salvar** e aguardar propagação (15 min - 48h)

---

## ⏱️ Linha do Tempo Completa

```
00:00 min → Criar repositório GitHub
02:00 min → Enviar código (git push)
05:00 min → Ativar GitHub Pages
10:00 min → Configurar DNS Registro.br
15:00 min → GitHub Actions processa (aguardar)
30:00 min → DNS começa a propagar
02:00 hrs → DNS propagado (geralmente)
```

**Total**: 15 minutos de trabalho + 2-3 horas de propagação automática

---

## 🔍 Verificar Deployment

### 1️⃣ GitHub Actions (3-5 minutos após push)

- Acesse: https://github.com/ADNexpert/movimento-voz/actions
- Aguarde bolinha amarela 🟡 ficar verde ✅

### 2️⃣ GitHub Pages (após Actions completar)

- Teste: https://adnexpert.github.io/movimento-voz/
- Deve carregar o aplicativo Flutter

### 3️⃣ Domínio Personalizado (após DNS propagar)

- Teste: https://app.movimentovoz.com.br
- Use: https://dnschecker.org para verificar propagação

---

## 📊 Status Final Esperado

Após tudo configurado:

```
✅ Repositório criado: github.com/ADNexpert/movimento-voz
✅ Código enviado: git push concluído
✅ GitHub Actions: Workflow executando
✅ GitHub Pages: Ativo em gh-pages branch
✅ DNS configurado: app → adnexpert.github.io
✅ HTTPS ativo: Certificado SSL emitido
✅ Site acessível: app.movimentovoz.com.br
```

---

## 🚨 Problemas Comuns

### ❌ "remote: Permission denied"
**Solução**: Use Personal Access Token ao invés da senha
- https://github.com/settings/tokens
- Marque: `repo`, `workflow`

### ❌ GitHub Actions falhou
**Solução**: Verificar permissões
- Settings → Actions → General
- Workflow permissions: **Read and write** ✅

### ❌ DNS não funciona após 24h
**Solução**: Verificar configuração no Registro.br
- Confirme: Host = `app`, Destino = `adnexpert.github.io.`
- Teste: https://dnschecker.org

### ❌ Site mostra 404
**Solução**: Aguardar GitHub Actions completar
- Vá em Actions tab e aguarde ✅ verde
- Branch `gh-pages` deve ser criado automaticamente

---

## 🔄 Atualizações Futuras

### Deploy Automático Configurado! 🎉

Toda vez que você fizer `git push`, o site atualiza automaticamente:

```bash
cd /home/user/flutter_app

# Fazer alterações no código...

# Commit e push
git add .
git commit -m "Sua mensagem aqui"
git push origin main

# Aguardar 3-5 minutos → Site atualizado!
```

---

## 📚 Documentação Completa

- 📖 **Guia Completo**: `GUIA_COMPLETO_DEPLOYMENT.md`
- 🌐 **DNS Detalhado**: `CONFIGURAR_DNS_REGISTRO_BR.md`
- 🤖 **Script Auto**: `DEPLOY_AUTOMATICO.sh`

---

## ✅ Checklist Final

Antes de considerar completo:

- [ ] Repositório `movimento-voz` criado no GitHub
- [ ] Código enviado com `git push`
- [ ] GitHub Actions executado com sucesso ✅
- [ ] GitHub Pages ativado (Settings → Pages)
- [ ] Domínio `app.movimentovoz.com.br` configurado
- [ ] CNAME adicionado no Registro.br
- [ ] DNS propagado (teste em dnschecker.org)
- [ ] Site acessível em `https://app.movimentovoz.com.br`
- [ ] HTTPS funcionando (certificado SSL ativo)
- [ ] Site `www.movimentovoz.com.br` continua no Hostinger ✅

---

## 🎉 Resultado Final

**Aplicativo Movimento Voz disponível em:**
- 🌐 **https://app.movimentovoz.com.br**

**Seus outros sites continuam funcionando:**
- ✅ **https://www.movimentovoz.com.br** (Hostinger)
- ✅ **https://movimentovoz.com.br** (Hostinger)

**🚀 Deploy automático ativo!**
