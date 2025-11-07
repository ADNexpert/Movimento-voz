# 🚀 Como Hospedar no GitHub Pages - Guia Visual

## ✅ VERSÃO ATUALIZADA DO APP

**📦 Baixe aqui:** https://page.gensparksite.com/project_backups/movimento-voz-github-ready.tar.gz

Esta versão já inclui:
- ✅ GitHub Actions configurado (deploy automático)
- ✅ Todas as 5 telas funcionando
- ✅ WhatsApp integrado (65 99940-3719)
- ✅ Scripts de deploy prontos

---

## 📋 PASSO A PASSO COMPLETO

### **1️⃣ Criar Repositório no GitHub**

1. Acesse: **https://github.com/new**
2. Preencha:
   ```
   Nome: movimento-voz
   Descrição: Aplicativo para apoiar mulheres e crianças
   Visibilidade: PÚBLICO ✓ (importante para GitHub Pages grátis)
   
   ⚠️ NÃO marque:
   - Add a README file
   - Add .gitignore
   - Choose a license
   ```
3. Clique em: **"Create repository"**

### **2️⃣ Baixar e Extrair o Código**

1. **Baixe:** https://page.gensparksite.com/project_backups/movimento-voz-github-ready.tar.gz
2. **Extraia** a pasta no seu computador
3. **Abra o terminal** nesta pasta

### **3️⃣ Configurar Git (Primeira vez)**

Se é sua primeira vez usando Git, configure seu nome e email:

```bash
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"
```

### **4️⃣ Enviar para GitHub**

**⚠️ IMPORTANTE:** Substitua `SEU-USUARIO` pelo seu nome de usuário do GitHub!

```bash
# Adicionar origem remota
git remote add origin https://github.com/SEU-USUARIO/movimento-voz.git

# Enviar código
git push -u origin main
```

**Se pedir autenticação:**
- Use seu **Personal Access Token** (não senha)
- Como criar token: https://github.com/settings/tokens
  - Clique em "Generate new token (classic)"
  - Marque: `repo` (Full control of private repositories)
  - Copie o token e use como senha

### **5️⃣ Ativar GitHub Pages**

1. Vá no seu repositório no GitHub
2. Clique em: **Settings** (⚙️)
3. No menu lateral: **Pages**
4. Em **Source**, selecione:
   ```
   Deploy from a branch
   Branch: gh-pages / (root)
   ```
5. Clique em: **Save**

### **6️⃣ Aguardar Deploy Automático**

1. Vá em: **Actions** (no topo do repositório)
2. Você verá um workflow rodando (🟡 amarelo)
3. Aguarde ficar verde ✅ (2-3 minutos)
4. Pronto! Seu app está online!

### **7️⃣ Acessar seu App**

**URL do App:**
```
https://SEU-USUARIO.github.io/movimento-voz/
```

**Exemplo:** Se seu usuário é `natynegocio`, será:
```
https://natynegocio.github.io/movimento-voz/
```

---

## 🔄 ATUALIZAÇÕES FUTURAS

Quando você fizer mudanças no código:

```bash
# Na pasta do projeto
git add .
git commit -m "Descrição da mudança"
git push origin main
```

O GitHub Actions **fará deploy automático** em 2-3 minutos! ✨

---

## 🌐 URL PERSONALIZADA (Opcional)

### Se você tem um domínio próprio (ex: movimentovoz.com.br):

1. **No seu provedor de domínio** (Registro.br, GoDaddy, etc):
   
   Adicione estes registros DNS:
   ```
   Tipo: A
   Nome: @
   Valor: 185.199.108.153
   
   Tipo: A
   Nome: @
   Valor: 185.199.109.153
   
   Tipo: A
   Nome: @
   Valor: 185.199.110.153
   
   Tipo: A
   Nome: @
   Valor: 185.199.111.153
   
   Tipo: CNAME
   Nome: www
   Valor: SEU-USUARIO.github.io
   ```

2. **No GitHub:**
   - Settings > Pages > Custom domain
   - Digite: `movimentovoz.com.br`
   - Marque: ✓ Enforce HTTPS
   - Save

3. **Aguarde** propagação DNS (até 24 horas)

---

## 🆘 PROBLEMAS COMUNS

### ❌ "remote: Repository not found"
**Solução:** Verifique se o nome do repositório está correto e se você tem permissão.

### ❌ "Authentication failed"
**Solução:** Use Personal Access Token ao invés de senha.
Crie em: https://github.com/settings/tokens

### ❌ "refusing to merge unrelated histories"
**Solução:**
```bash
git pull origin main --allow-unrelated-histories
git push origin main
```

### ❌ Página em branco após deploy
**Solução:** Verifique se o `base-href` está correto no workflow (linha 24).
Deve ser: `--base-href "/movimento-voz/"`

### ❌ Assets não carregam (imagens, ícones)
**Solução:** Isso é causado pelo `base-href`. Está corrigido no workflow!

---

## 📞 SUPORTE

Se tiver qualquer dúvida, me avise! 

**Status do Projeto:**
- ✅ Código pronto
- ✅ GitHub Actions configurado
- ✅ Deploy automático funcionando
- ✅ 5 telas completas
- ✅ WhatsApp integrado

**Você só precisa:**
1. Criar repositório
2. Fazer upload do código
3. Ativar GitHub Pages

**Tempo total:** 10 minutos! ⚡

---

## 🎯 CHECKLIST FINAL

- [ ] Baixei o código
- [ ] Criei repositório no GitHub (público)
- [ ] Configurei git no terminal
- [ ] Enviei código para GitHub
- [ ] Ativei GitHub Pages (branch: gh-pages)
- [ ] Aguardei Actions concluir
- [ ] Acessei a URL do app

**Quando marcar todos ✅ = App no ar! 🚀**
