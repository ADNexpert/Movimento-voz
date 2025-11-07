# ⚡ Comandos Rápidos - Deploy Movimento Voz

## 🎯 Links Importantes

- **Repositório GitHub**: https://github.com/ADNexpert/movimento-voz
- **Criar Repositório**: https://github.com/new
- **GitHub Token**: https://github.com/settings/tokens
- **GitHub Pages**: https://github.com/ADNexpert/movimento-voz/settings/pages
- **Registro.br DNS**: https://registro.br
- **Testar DNS**: https://dnschecker.org

---

## 🚀 Deploy Completo (Passo a Passo)

### 1️⃣ Criar Repositório no GitHub
```
Acesse: https://github.com/new

Nome: movimento-voz
Descrição: Aplicativo Movimento Voz
Visibilidade: Public
✅ Criar repository
```

### 2️⃣ Conectar e Enviar Código
```bash
cd /home/user/flutter_app

# Adicionar remote
git remote add origin https://github.com/ADNexpert/movimento-voz.git

# Verificar
git remote -v

# Enviar código
git add .
git commit -m "Deploy inicial - Aplicativo Movimento Voz"
git push -u origin main --force
```

**🔐 Se pedir senha**: Use Personal Access Token (não a senha da conta)

### 3️⃣ Ativar GitHub Pages
```
Acesse: https://github.com/ADNexpert/movimento-voz/settings/pages

Source:
- Branch: gh-pages
- Folder: / (root)
✅ Save

Custom domain: app.movimentovoz.com.br
✅ Save

✅ Enforce HTTPS (marcar após DNS configurado)
```

### 4️⃣ Configurar DNS (Registro.br)
```
Acesse: https://registro.br
→ Meus Domínios → movimentovoz.com.br → Editar Zona DNS

ADICIONAR NOVO REGISTRO:
Tipo: CNAME
Host: app
Destino: adnexpert.github.io.
TTL: 3600

✅ Salvar
```

### 5️⃣ Aguardar e Testar
```
⏳ Aguardar propagação DNS: 15 min a 48h (geralmente 30 min)

Testar DNS:
- https://dnschecker.org → app.movimentovoz.com.br

Testar Site:
- https://adnexpert.github.io/movimento-voz/
- https://app.movimentovoz.com.br (após DNS propagar)
```

---

## 🔄 Atualizações Futuras

### Deploy Automático (Após Configuração Inicial)
```bash
cd /home/user/flutter_app

# Fazer alterações no código...

# Commit e push
git add .
git commit -m "Descrição da alteração"
git push origin main

# GitHub Actions faz deploy automático em 3-5 minutos ✅
```

---

## 🔍 Verificações Úteis

### Verificar Status Git Local
```bash
cd /home/user/flutter_app
git status
git log --oneline -5
```

### Verificar Remote GitHub
```bash
cd /home/user/flutter_app
git remote -v
```

### Verificar DNS Propagation
```bash
# Online
https://dnschecker.org

# Linha de comando (Windows)
nslookup app.movimentovoz.com.br

# Linha de comando (Linux/Mac)
dig app.movimentovoz.com.br
```

### Verificar GitHub Actions
```
Acesse: https://github.com/ADNexpert/movimento-voz/actions

✅ Verde = Sucesso
🟡 Amarelo = Rodando
❌ Vermelho = Erro (ver logs)
```

---

## 🛠️ Resolver Problemas Comuns

### Problema: Push Falhou (Authentication)
```bash
# Gerar token: https://github.com/settings/tokens
# Selecionar: repo, workflow
# Usar token como senha (não a senha da conta)

# Ou configurar credential helper
git config --global credential.helper store
```

### Problema: GitHub Actions Falhou
```
1. Ir em: Settings → Actions → General
2. Workflow permissions: Read and write permissions
3. ✅ Salvar
4. Re-run workflow em Actions
```

### Problema: 404 no Site
```
1. Verificar se GitHub Actions completou (✅ verde)
2. Verificar se branch gh-pages foi criado
3. Verificar Settings → Pages está ativo
4. Aguardar alguns minutos
```

### Problema: DNS Não Funciona
```
1. Verificar se CNAME foi salvo no Registro.br
2. Testar em https://dnschecker.org
3. Aguardar mais tempo (até 48h)
4. Verificar se digitou corretamente: adnexpert.github.io.
```

### Problema: HTTPS Não Funciona
```
1. Aguardar propagação DNS completa
2. GitHub leva tempo para emitir certificado SSL
3. Pode levar até 24 horas
4. Verificar se "Enforce HTTPS" está marcado
```

---

## 📊 Configuração DNS Final

```
Tipo    Host    Destino                     TTL
────────────────────────────────────────────────────
CNAME   www     [Hostinger]                 3600
A       @       [Hostinger IP]              3600
CNAME   app     adnexpert.github.io.        3600  ← NOVO
```

---

## ✅ Checklist Completo

**Antes de GitHub**:
- [ ] Código Flutter completo e funcionando
- [ ] Git inicializado localmente
- [ ] Commits criados

**GitHub Setup**:
- [ ] Repositório criado: movimento-voz
- [ ] Remote adicionado localmente
- [ ] Código enviado (git push)
- [ ] GitHub Actions executado com sucesso
- [ ] Branch gh-pages criado automaticamente

**GitHub Pages**:
- [ ] GitHub Pages ativado
- [ ] Source: gh-pages / (root)
- [ ] Custom domain: app.movimentovoz.com.br
- [ ] Enforce HTTPS marcado

**DNS (Registro.br)**:
- [ ] CNAME adicionado: app → adnexpert.github.io.
- [ ] Registro salvo com sucesso
- [ ] DNS propagado (teste em dnschecker.org)

**Verificação Final**:
- [ ] https://adnexpert.github.io/movimento-voz/ funciona
- [ ] https://app.movimentovoz.com.br funciona
- [ ] HTTPS ativo (certificado SSL)
- [ ] www.movimentovoz.com.br continua no Hostinger
- [ ] Deploy automático funcionando

---

## 🆘 Suporte e Ajuda

### Documentação Completa
- `GUIA_COMPLETO_DEPLOYMENT.md` - Guia detalhado passo a passo
- `CONFIGURAR_DNS_REGISTRO_BR.md` - Guia específico DNS

### Links Úteis
- GitHub Pages Docs: https://docs.github.com/pages
- Registro.br FAQ: https://registro.br/faq/
- GitHub Actions: https://docs.github.com/actions

### Contatos Registro.br
- Telefone: 0800 772 0000
- Chat: https://registro.br

---

**🎉 Boa sorte com o deploy!**
