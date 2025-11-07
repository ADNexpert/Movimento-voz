# 🌐 Como Usar Domínio Personalizado no GitHub Pages

## 🎯 RESULTADO FINAL

Ao invés de: `https://usuario.github.io/movimento-voz/`

Você terá: `https://movimentovoz.com.br` ✨

---

## 💰 CUSTO

**Domínio .com.br:** R$ 40-80 por ano (cerca de R$ 4-7 por mês)

**Recomendações:**
- **Registro.br** (mais barato para .com.br): ~R$ 40/ano
- **GoDaddy** (fácil de usar): ~R$ 50-80/ano  
- **Hostinger** (com bônus): ~R$ 45/ano

---

## 📋 PASSO A PASSO COMPLETO

### **1️⃣ Comprar Domínio**

**Opções de nomes sugeridos:**
- `movimentovoz.com.br`
- `movimentovoz.org.br`
- `appmovimentovoz.com.br`
- `vozativa.com.br`
- `vozdemulher.com.br`

**Onde comprar (escolha um):**

**A) Registro.br (Mais barato - Recomendado):**
1. Acesse: https://registro.br
2. Pesquise o nome desejado
3. Clique em "Registrar"
4. Crie conta e pague (boleto, PIX ou cartão)

**B) GoDaddy (Internacional - Fácil):**
1. Acesse: https://godaddy.com/pt-br
2. Pesquise o domínio
3. Adicione ao carrinho
4. Pague

**C) Hostinger (Bom suporte):**
1. Acesse: https://hostinger.com.br
2. Compre domínio
3. Configure

---

### **2️⃣ Configurar DNS (No Painel do Domínio)**

Depois de comprar, entre no painel de gerenciamento de DNS e adicione:

#### **Para Registro.br:**

1. Entre em: https://registro.br
2. Vá em "Meus Domínios"
3. Clique no domínio comprado
4. Vá em "Editar Zona DNS"
5. Adicione estes registros:

```dns
# Registros A (para apex domain - sem www)
Tipo: A
Host: @
Valor: 185.199.108.153
TTL: 3600

Tipo: A
Host: @
Valor: 185.199.109.153
TTL: 3600

Tipo: A
Host: @
Valor: 185.199.110.153
TTL: 3600

Tipo: A
Host: @
Valor: 185.199.111.153
TTL: 3600

# Registro CNAME (para www)
Tipo: CNAME
Host: www
Valor: SEU-USUARIO.github.io
TTL: 3600
```

**⚠️ Substitua `SEU-USUARIO` pelo seu usuário do GitHub!**

#### **Para GoDaddy/Hostinger:**

Os passos são similares, mas a interface é diferente:

1. Entre no painel
2. Vá em "Gerenciar DNS" ou "DNS Management"
3. Adicione os mesmos registros acima

---

### **3️⃣ Configurar no GitHub**

1. Vá no seu repositório: `https://github.com/SEU-USUARIO/movimento-voz`
2. Clique em **Settings** (⚙️)
3. No menu lateral, clique em **Pages**
4. Em **Custom domain**, digite: `movimentovoz.com.br` (seu domínio)
5. Marque: ✓ **Enforce HTTPS** (obrigatório)
6. Clique em **Save**

---

### **4️⃣ Aguardar Propagação DNS**

**Tempo:** 5 minutos a 24 horas (geralmente 1-2 horas)

**Como verificar se propagou:**
1. Acesse: https://dnschecker.org
2. Digite seu domínio: `movimentovoz.com.br`
3. Selecione "A" record
4. Clique em "Search"
5. Deve mostrar os IPs do GitHub em verde ✅

---

### **5️⃣ Testar!**

Acesse: `https://movimentovoz.com.br`

**Se aparecer um erro de certificado:**
- É normal nas primeiras horas
- O GitHub está gerando o certificado SSL
- Aguarde 1-2 horas e tente novamente

---

## 🎯 RESUMO VISUAL

```
ANTES:
https://natynegocio.github.io/movimento-voz/
       ↓ ↓ ↓

DEPOIS:
https://movimentovoz.com.br
```

**Muito mais profissional! ✨**

---

## 💡 DICAS DE NOMES DE DOMÍNIO

### **Opções Disponíveis (verifique disponibilidade):**

**1. Focado no App:**
- `movimentovoz.com.br` ⭐ (primeira escolha)
- `appmovimentovoz.com.br`
- `movimentovoz.org.br`

**2. Focado na Causa:**
- `vozativa.com.br`
- `vozdemulher.com.br`
- `vozqueapoio.com.br`
- `vozprotegida.com.br`

**3. Focado em Apoio:**
- `apoiomulher.com.br`
- `redeapoio.com.br`
- `amparoemrede.com.br`

**4. Curtos e Memoráveis:**
- `voz.app.br`
- `apoiovoz.com.br`
- `vozapp.com.br`

---

## 🆓 ALTERNATIVA GRATUITA (Subdomínio)

Se não quiser comprar domínio agora, você pode usar **subdomínios gratuitos**:

### **Opção A: Freenom (Domínios .tk, .ml, .ga grátis)**
1. Acesse: https://freenom.com
2. Registre domínio gratuito: `movimentovoz.tk`
3. Configure DNS igual ao Registro.br
4. Funciona perfeitamente!

**Exemplo:** `movimentovoz.tk` ou `movimentovoz.ml`

### **Opção B: DuckDNS (Subdomínio grátis)**
1. Acesse: https://duckdns.org
2. Registre: `movimentovoz.duckdns.org`
3. Configure

---

## ⚖️ COMPARAÇÃO

| Opção | Custo | Profissionalismo | Facilidade |
|-------|-------|------------------|------------|
| **GitHub Pages padrão** | 🟢 Grátis | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Domínio .com.br** | 💰 R$ 40/ano | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ |
| **Freenom (.tk/.ml)** | 🟢 Grátis | ⭐⭐ | ⭐⭐⭐ |
| **DuckDNS** | 🟢 Grátis | ⭐⭐ | ⭐⭐⭐⭐ |

---

## 🎯 MINHA RECOMENDAÇÃO

### **Fase 1 (Agora):**
Use a URL padrão do GitHub:
```
https://SEU-USUARIO.github.io/movimento-voz/
```
- Grátis
- Funciona imediatamente
- Profissional o suficiente

### **Fase 2 (Futuro - quando tiver público):**
Compre domínio personalizado:
```
https://movimentovoz.com.br
```
- Mais profissional
- Marca própria
- Fácil de divulgar

---

## 📞 PRECISA DE AJUDA?

Se decidir comprar domínio, posso te ajudar com:
1. Configuração completa de DNS
2. Troubleshooting de propagação
3. Certificado SSL
4. Qualquer problema técnico

**Só me avisar!** 😊

---

## ✅ CHECKLIST

### **Opção Gratuita (Agora):**
- [ ] Fazer deploy no GitHub Pages
- [ ] Usar URL: `usuario.github.io/movimento-voz/`
- [ ] Divulgar app

### **Opção Paga (Futuro):**
- [ ] Escolher nome do domínio
- [ ] Comprar em Registro.br (~R$ 40)
- [ ] Configurar DNS (colar registros)
- [ ] Conectar no GitHub Pages
- [ ] Aguardar propagação (1-24h)
- [ ] Ativar HTTPS
- [ ] Testar URL final

**Ambas funcionam perfeitamente! Você escolhe! 🚀**
