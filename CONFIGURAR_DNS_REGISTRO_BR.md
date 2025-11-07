# 🌐 Guia Passo a Passo - Configurar DNS no Registro.br

## ✅ **GARANTIA DE SEGURANÇA**

**❓ Meu site atual será afetado?**
- **❌ NÃO!** Seu site `www.movimentovoz.com.br` continuará no Hostinger
- Você está apenas **ADICIONANDO** um novo subdomínio (`app`)
- Os subdomínios são **completamente independentes**

---

## 📊 Configuração DNS Final (Visão Geral)

Depois desta configuração, você terá:

```
┌─────────────────────────────────────────────────────┐
│  movimentovoz.com.br (domínio principal)            │
├─────────────────────────────────────────────────────┤
│  ✅ www  → Hostinger (seu site atual)               │
│  ✅ @    → Hostinger (raiz - se configurado)        │
│  ✅ app  → GitHub Pages (aplicativo novo) ← NOVO!   │
└─────────────────────────────────────────────────────┘
```

**🔒 Cada linha é independente - mexer em `app` não afeta `www`**

---

## 🚀 Passo a Passo Detalhado

### **PASSO 1: Acessar Painel do Registro.br**

1. Abra seu navegador
2. Acesse: **https://registro.br**
3. Clique em **"Entrar"** (canto superior direito)
4. Faça login com:
   - **CPF/CNPJ**
   - **Senha**

---

### **PASSO 2: Localizar Seu Domínio**

1. Após login, você verá a página "Meus Domínios"
2. Procure por: **`movimentovoz.com.br`**
3. Clique no nome do domínio para acessar

---

### **PASSO 3: Acessar Editor de DNS**

1. Na página do domínio, procure no menu lateral ou aba superior:
   - **"DNS"** ou
   - **"Editar Zona DNS"** ou
   - **"Gerenciar DNS"**
2. Clique nesta opção

---

### **PASSO 4: Visualizar Registros Atuais**

Você verá uma tabela com seus registros DNS atuais, algo parecido com:

```
┌──────┬──────┬─────────────────────────────┬──────┐
│ Tipo │ Host │ Destino/Valor               │ TTL  │
├──────┼──────┼─────────────────────────────┼──────┤
│ A    │ www  │ 123.45.67.89 (Hostinger)    │ 3600 │
│ A    │ @    │ 123.45.67.89 (Hostinger)    │ 3600 │
└──────┴──────┴─────────────────────────────┴──────┘
```

**⚠️ NÃO MEXA nos registros existentes!**

---

### **PASSO 5: Adicionar Novo Registro CNAME**

1. Procure um botão: **"Adicionar Registro"** ou **"Novo Registro"** ou **"+"**
2. Clique neste botão

3. **Preencha o formulário exatamente assim**:

```
┌─────────────────────────────────────────────────┐
│  TIPO:    [Selecione] CNAME                     │
│  HOST:    app                                   │
│  DESTINO: adnexpert.github.io.                  │
│  TTL:     3600                                  │
└─────────────────────────────────────────────────┘
```

#### ⚠️ **ATENÇÃO - Detalhes Importantes**:

**Campo "HOST"**:
- Digite apenas: `app`
- **NÃO** digite: `app.movimentovoz.com.br`
- **NÃO** digite: `@app`
- Apenas: **`app`**

**Campo "DESTINO"**:
- Digite: `adnexpert.github.io.`
- **⚠️ IMPORTANTE**: Inclua o **PONTO no final** (`.`)
- Alguns painéis aceitam sem ponto, mas é mais seguro com ponto
- Se o painel adicionar automaticamente, tudo bem

**Campo "TTL"**:
- Digite: `3600` (1 hora)
- Ou deixe o padrão se já estiver preenchido

---

### **PASSO 6: Salvar Alterações**

1. Revise as informações:
   ```
   Tipo: CNAME
   Host: app
   Destino: adnexpert.github.io.
   TTL: 3600
   ```

2. Clique em: **"Salvar"** ou **"Adicionar"** ou **"Confirmar"**

3. **Confirmação**: Você deve ver uma mensagem de sucesso tipo:
   - "Registro adicionado com sucesso"
   - "Alterações salvas"

---

### **PASSO 7: Verificar Registros Atualizados**

Após salvar, sua tabela DNS deve mostrar:

```
┌──────┬──────┬─────────────────────────────┬──────┐
│ Tipo │ Host │ Destino/Valor               │ TTL  │
├──────┼──────┼─────────────────────────────┼──────┤
│ A    │ www  │ 123.45.67.89 (Hostinger)    │ 3600 │
│ A    │ @    │ 123.45.67.89 (Hostinger)    │ 3600 │
│ CNAME│ app  │ adnexpert.github.io.        │ 3600 │ ← NOVO!
└──────┴──────┴─────────────────────────────┴──────┘
```

**✅ Perfeito!** Agora você tem 3 registros independentes.

---

## ⏱️ Tempo de Propagação

### O Que Significa?
DNS é um sistema global. Após adicionar o registro, leva um tempo para todos os servidores do mundo se atualizarem.

### Quanto Tempo?
- **Mínimo**: 15-30 minutos
- **Normal**: 1-2 horas
- **Máximo**: 48 horas (raro)

### Durante Este Período:
- ⏳ `app.movimentovoz.com.br` pode não funcionar ainda
- ✅ `www.movimentovoz.com.br` continua funcionando normalmente
- 🔄 Teste periodicamente

---

## 🔍 Como Testar se o DNS Propagou

### Método 1: Ferramentas Online (Mais Fácil)

1. Acesse: **https://dnschecker.org**
2. Digite: `app.movimentovoz.com.br`
3. Selecione tipo: **CNAME**
4. Clique em **"Search"**

**Resultado esperado**:
```
app.movimentovoz.com.br → adnexpert.github.io
```

Se aparecer "No record found" ou vazio, aguarde mais um pouco.

### Método 2: Linha de Comando

**Windows (PowerShell ou CMD)**:
```cmd
nslookup app.movimentovoz.com.br
```

**Linux/Mac (Terminal)**:
```bash
dig app.movimentovoz.com.br CNAME
```

**Resultado esperado**:
```
app.movimentovoz.com.br    CNAME    adnexpert.github.io.
```

---

## 🎯 Checklist de Verificação

Antes de considerar completo, confirme:

### No Registro.br:
- [ ] Acessou o painel do Registro.br
- [ ] Localizou o domínio `movimentovoz.com.br`
- [ ] Abriu o editor de DNS
- [ ] Adicionou novo registro CNAME
- [ ] Host: `app`
- [ ] Destino: `adnexpert.github.io.`
- [ ] TTL: `3600`
- [ ] Salvou as alterações
- [ ] Registro aparece na lista de DNS

### Após Propagação:
- [ ] Testou em https://dnschecker.org
- [ ] DNS aponta corretamente para `adnexpert.github.io`
- [ ] Site `www.movimentovoz.com.br` continua funcionando (Hostinger)
- [ ] Aplicativo acessível em `https://app.movimentovoz.com.br`

---

## 🚨 Troubleshooting (Problemas Comuns)

### Problema 1: "Registro já existe"
**Causa**: Já existe um registro com host `app`
**Solução**: 
- Edite o registro existente ao invés de criar novo
- Ou delete o antigo e crie novo

### Problema 2: "Destino inválido"
**Causa**: Formato do destino incorreto
**Soluções**:
- Tente COM ponto final: `adnexpert.github.io.`
- Tente SEM ponto final: `adnexpert.github.io`
- Verifique se não tem espaços extras

### Problema 3: "Não consigo salvar"
**Causas possíveis**:
- Verificar se está logado corretamente
- Verificar se o domínio não está bloqueado/suspenso
- Tentar em outro navegador
- Limpar cache do navegador

### Problema 4: DNS Não Propaga (após 48h)
**Soluções**:
1. Verifique se salvou corretamente no Registro.br
2. Verifique se o registro aparece na lista
3. Tente deletar e criar novamente
4. Entre em contato com suporte do Registro.br

---

## 📞 Suporte Registro.br

Se precisar de ajuda técnica do Registro.br:

- **Telefone**: 0800 772 0000 (segunda a sexta, 9h às 18h)
- **Chat**: https://registro.br (canto inferior direito)
- **FAQ**: https://registro.br/faq/

---

## ✅ Resumo Visual

```
ANTES:
www.movimentovoz.com.br ──┐
movimentovoz.com.br ──────┤──→ Hostinger (seu site)
                          │
[app não existe ainda]    └──→ (vazio)


DEPOIS:
www.movimentovoz.com.br ──┐
movimentovoz.com.br ──────┤──→ Hostinger (continua igual!)
                          │
app.movimentovoz.com.br ──┘──→ GitHub Pages (novo!)
```

---

**🎉 Pronto! Configuração DNS completa!**

Agora aguarde a propagação e seu aplicativo estará disponível em:
**https://app.movimentovoz.com.br** 🚀
