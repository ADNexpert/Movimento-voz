# 🚀 Guia Completo - Deploy Movimento Voz

## 📋 Informações do Projeto

- **Usuário GitHub**: `ADNexpert`
- **Repositório**: `movimento-voz`
- **URL Final**: `https://app.movimentovoz.com.br`
- **GitHub Pages URL**: `https://adnexpert.github.io/movimento-voz/`

---

## ✅ **CONFIRMAÇÃO: SEU SITE ATUAL ESTÁ SEGURO!**

### DNS Verificado (Status Atual):
- ✅ `www.movimentovoz.com.br` → **HOSTINGER** (continua funcionando normalmente)
- ✅ `movimentovoz.com.br` → **HOSTINGER** (continua funcionando normalmente)
- ⚪ `app.movimentovoz.com.br` → **NÃO EXISTE** (livre para configurar)

**🛡️ GARANTIA**: Adicionar o CNAME para `app` **NÃO afetará** seu site atual!

---

## 📝 Passo 1: Criar Repositório no GitHub

### 1.1 Acesse GitHub
1. Vá para: **https://github.com/ADNexpert**
2. Faça login (se necessário)

### 1.2 Criar Novo Repositório
1. Clique no botão **"+"** (canto superior direito)
2. Selecione **"New repository"**

### 1.3 Configurar Repositório
```
Repository name: movimento-voz
Description: Aplicativo Movimento Voz - Apoio a mulheres e crianças
Visibility: ✅ Public (obrigatório para GitHub Pages gratuito)
Initialize: ❌ NÃO adicione README, .gitignore ou license
```

3. Clique em **"Create repository"**

---

## 📤 Passo 2: Enviar Código para GitHub

### 2.1 Conectar Repositório Local ao GitHub

Após criar o repositório no GitHub, execute estes comandos:

```bash
cd /home/user/flutter_app

# Adicionar remote do GitHub
git remote add origin https://github.com/ADNexpert/movimento-voz.git

# Verificar se foi adicionado corretamente
git remote -v
```

### 2.2 Preparar e Enviar Código

```bash
# Adicionar todos os arquivos
git add .

# Criar commit com as alterações
git commit -m "Deploy inicial - Aplicativo Movimento Voz"

# Enviar para GitHub (primeira vez - force push)
git push -u origin main --force
```

**🔐 Autenticação**: Se pedir senha, use um **Personal Access Token** (não a senha da conta):
- Vá em: https://github.com/settings/tokens
- Generate new token (classic)
- Marque: `repo`, `workflow`
- Use o token como senha

---

## ⚙️ Passo 3: Ativar GitHub Pages

### 3.1 Acessar Configurações do Repositório
1. No repositório `https://github.com/ADNexpert/movimento-voz`
2. Clique em **"Settings"** (aba superior)

### 3.2 Configurar GitHub Pages
1. No menu lateral esquerdo, clique em **"Pages"**
2. Em **"Source"**, selecione:
   - **Branch**: `gh-pages`
   - **Folder**: `/ (root)`
3. Clique em **"Save"**

### 3.3 Adicionar Domínio Personalizado
1. Ainda na página "Pages"
2. Em **"Custom domain"**, digite: `app.movimentovoz.com.br`
3. Clique em **"Save"**
4. Marque a opção: ✅ **"Enforce HTTPS"** (aguarde alguns minutos após configurar DNS)

---

## 🌐 Passo 4: Configurar DNS no Registro.br

### 4.1 Acessar Painel DNS
1. Acesse: **https://registro.br**
2. Faça login com suas credenciais
3. Vá em **"Meus Domínios"**
4. Clique em **"movimentovoz.com.br"**
5. Selecione **"Editar Zona DNS"**

### 4.2 Adicionar Registro CNAME

**⚠️ IMPORTANTE**: Você vai **ADICIONAR** um novo registro, **NÃO modificar** os existentes!

#### Configuração do Novo Registro:

```
Tipo: CNAME
Host/Nome: app
Destino/Valor: adnexpert.github.io.
TTL: 3600 (1 hora)
```

**⚠️ ATENÇÃO ao PONTO FINAL**: 
- Correto: `adnexpert.github.io.` (com ponto no final)
- Errado: `adnexpert.github.io` (sem ponto)

### 4.3 Salvar e Aguardar Propagação

1. Clique em **"Salvar"** ou **"Adicionar"**
2. **Aguarde a propagação DNS**: 15 minutos a 48 horas (geralmente 30 min)

---

## 🔍 Passo 5: Verificar Deployment

### 5.1 Verificar GitHub Actions
1. No repositório, clique na aba **"Actions"**
2. Você verá um workflow rodando (bolinha amarela 🟡)
3. Aguarde até ficar verde ✅ (aproximadamente 3-5 minutos)

### 5.2 Verificar GitHub Pages
1. Vá em **Settings** → **Pages**
2. Você verá: **"Your site is published at https://app.movimentovoz.com.br"**

### 5.3 Testar URLs

Após propagação DNS e GitHub Actions completar:

1. **GitHub Pages direto**: https://adnexpert.github.io/movimento-voz/
2. **Domínio personalizado**: https://app.movimentovoz.com.br

---

## 🛠️ Passo 6: Verificar DNS (Opcional)

### Comandos para Testar Propagação:

```bash
# Windows (CMD ou PowerShell)
nslookup app.movimentovoz.com.br

# Linux/Mac
dig app.movimentovoz.com.br

# Ou use ferramentas online:
# https://dnschecker.org
```

**Resultado esperado**:
```
app.movimentovoz.com.br → adnexpert.github.io
```

---

## 📊 Configuração DNS Completa (Final)

Após tudo configurado, seu DNS no Registro.br deve ter:

| Tipo | Host | Destino | TTL |
|------|------|---------|-----|
| **A ou CNAME** | `www` | Servidor Hostinger | 3600 |
| **A ou CNAME** | `@` (raiz) | Servidor Hostinger | 3600 |
| **CNAME** | `app` | `adnexpert.github.io.` | 3600 |

---

## 🎯 Resultado Final

### URLs Funcionando:
- ✅ `www.movimentovoz.com.br` → Site Hostinger (inalterado)
- ✅ `movimentovoz.com.br` → Site Hostinger (inalterado)
- ✅ `app.movimentovoz.com.br` → Aplicativo Flutter (GitHub Pages)

---

## 🔄 Atualizações Futuras (Deploy Automático)

### Como Funciona:
Toda vez que você fizer **push** para o repositório, o GitHub Actions vai:
1. ✅ Compilar o Flutter automaticamente
2. ✅ Fazer deploy para GitHub Pages
3. ✅ Atualizar o site em `app.movimentovoz.com.br`

### Fazer Nova Atualização:

```bash
cd /home/user/flutter_app

# Fazer alterações no código...

# Commit e push
git add .
git commit -m "Descrição da alteração"
git push origin main

# Aguardar 3-5 minutos para deploy automático
```

---

## 🚨 Solução de Problemas

### Problema 1: GitHub Actions Falhou
- Vá em **Actions** no repositório
- Clique no workflow que falhou
- Veja o log de erro
- Geralmente é problema de permissões ou configuração

**Solução**: Verificar em Settings → Actions → General:
- Workflow permissions: **Read and write permissions** ✅

### Problema 2: Domínio Não Funciona
- Aguarde mais tempo (propagação DNS pode levar até 48h)
- Verifique se o CNAME foi adicionado corretamente no Registro.br
- Teste com: https://dnschecker.org

### Problema 3: Site Mostra 404
- Verifique se GitHub Pages está ativo (Settings → Pages)
- Verifique se o workflow completou com sucesso (Actions)
- Verifique se o branch `gh-pages` foi criado

### Problema 4: HTTPS Não Funciona
- Aguarde alguns minutos após configurar o domínio personalizado
- GitHub Pages leva um tempo para emitir certificado SSL
- Pode levar até 24 horas em alguns casos

---

## 📞 Suporte

Se precisar de ajuda:
1. Verifique os logs do GitHub Actions
2. Consulte este guia novamente
3. Verifique a documentação oficial: https://docs.github.com/pages

---

## ✅ Checklist Final

Antes de considerar completo, verifique:

- [ ] Repositório criado no GitHub
- [ ] Código enviado (git push)
- [ ] GitHub Actions executado com sucesso (✅ verde)
- [ ] GitHub Pages ativado (Settings → Pages)
- [ ] Domínio personalizado adicionado (`app.movimentovoz.com.br`)
- [ ] CNAME configurado no Registro.br
- [ ] DNS propagado (teste com dnschecker.org)
- [ ] Site acessível em `https://app.movimentovoz.com.br`
- [ ] HTTPS funcionando (certificado SSL ativo)

---

**🎉 Pronto! Seu aplicativo estará no ar em `https://app.movimentovoz.com.br`**
