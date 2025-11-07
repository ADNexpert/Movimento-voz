#!/bin/bash

# 🚀 Script de Deploy Automático - Movimento Voz
# Usuário GitHub: ADNexpert
# Repositório: movimento-voz

echo "╔══════════════════════════════════════════════════════════╗"
echo "║   🚀 DEPLOY AUTOMÁTICO - MOVIMENTO VOZ                   ║"
echo "║   Usuário: ADNexpert                                     ║"
echo "║   Repositório: movimento-voz                             ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para imprimir com cor
print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

# Verificar se está no diretório correto
if [ ! -f "pubspec.yaml" ]; then
    print_error "Erro: pubspec.yaml não encontrado!"
    print_info "Execute este script de: /home/user/flutter_app/"
    exit 1
fi

print_success "Diretório correto detectado!"
echo ""

# Passo 1: Verificar Git
print_info "📋 Passo 1/6: Verificando configuração Git..."
if git rev-parse --git-dir > /dev/null 2>&1; then
    print_success "Repositório Git inicializado"
else
    print_warning "Inicializando repositório Git..."
    git init
    git config user.name "ADNexpert"
    git config user.email "adnexpert@github.com"
    print_success "Git configurado!"
fi
echo ""

# Passo 2: Verificar Remote
print_info "📋 Passo 2/6: Configurando remote do GitHub..."
REMOTE_URL="https://github.com/ADNexpert/movimento-voz.git"

if git remote | grep -q "origin"; then
    CURRENT_REMOTE=$(git remote get-url origin)
    if [ "$CURRENT_REMOTE" != "$REMOTE_URL" ]; then
        print_warning "Atualizando URL do remote..."
        git remote set-url origin "$REMOTE_URL"
    fi
    print_success "Remote já configurado: $REMOTE_URL"
else
    print_warning "Adicionando remote..."
    git remote add origin "$REMOTE_URL"
    print_success "Remote adicionado: $REMOTE_URL"
fi
echo ""

# Passo 3: Verificar arquivos importantes
print_info "📋 Passo 3/6: Verificando arquivos de deployment..."

if [ -f "web/CNAME" ]; then
    CNAME_CONTENT=$(cat web/CNAME)
    if [ "$CNAME_CONTENT" == "app.movimentovoz.com.br" ]; then
        print_success "CNAME configurado corretamente: $CNAME_CONTENT"
    else
        print_warning "Corrigindo CNAME..."
        echo "app.movimentovoz.com.br" > web/CNAME
        print_success "CNAME atualizado!"
    fi
else
    print_warning "Criando CNAME..."
    echo "app.movimentovoz.com.br" > web/CNAME
    print_success "CNAME criado!"
fi

if [ -f ".github/workflows/deploy.yml" ]; then
    print_success "GitHub Actions workflow encontrado"
else
    print_error "Workflow do GitHub Actions não encontrado!"
    print_info "Execute o setup completo primeiro"
    exit 1
fi
echo ""

# Passo 4: Preparar commit
print_info "📋 Passo 4/6: Preparando arquivos para commit..."
git add .

# Verificar se há mudanças
if git diff --staged --quiet; then
    print_warning "Nenhuma alteração detectada para commit"
    HAS_CHANGES=false
else
    print_success "Alterações detectadas e staged"
    git status --short
    HAS_CHANGES=true
fi
echo ""

# Passo 5: Commit
print_info "📋 Passo 5/6: Criando commit..."
if [ "$HAS_CHANGES" = true ]; then
    COMMIT_MSG="Deploy: Aplicativo Movimento Voz - $(date '+%Y-%m-%d %H:%M:%S')"
    git commit -m "$COMMIT_MSG"
    print_success "Commit criado: $COMMIT_MSG"
else
    print_info "Usando último commit existente"
fi
echo ""

# Passo 6: Push para GitHub
print_info "📋 Passo 6/6: Enviando para GitHub..."
print_warning "⚠️  IMPORTANTE: Você pode precisar autenticar!"
print_info "Se pedir senha, use um Personal Access Token"
print_info "Gere em: https://github.com/settings/tokens"
echo ""

read -p "Pressione ENTER para continuar com o push..." -r
echo ""

# Verificar se branch main existe no remote
if git ls-remote --heads origin main | grep -q main; then
    print_info "Branch main existe no remote. Fazendo push normal..."
    if git push origin main; then
        print_success "Push realizado com sucesso!"
    else
        print_error "Falha no push. Tentando force push..."
        if git push -f origin main; then
            print_success "Force push realizado com sucesso!"
        else
            print_error "Falha no push. Verifique suas credenciais."
            exit 1
        fi
    fi
else
    print_info "Primeira vez fazendo push. Usando push inicial..."
    if git push -u origin main; then
        print_success "Push inicial realizado com sucesso!"
    else
        print_error "Falha no push inicial."
        exit 1
    fi
fi
echo ""

# Resumo final
echo "╔══════════════════════════════════════════════════════════╗"
echo "║   ✅ DEPLOY CONCLUÍDO COM SUCESSO!                       ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
print_success "Código enviado para GitHub!"
print_info "Repositório: https://github.com/ADNexpert/movimento-voz"
echo ""
print_warning "⏳ Aguarde 3-5 minutos para o GitHub Actions processar"
print_info "Acompanhe em: https://github.com/ADNexpert/movimento-voz/actions"
echo ""
print_info "📋 PRÓXIMOS PASSOS:"
echo ""
echo "1️⃣  Ativar GitHub Pages:"
echo "   - Acesse: https://github.com/ADNexpert/movimento-voz/settings/pages"
echo "   - Source: Branch 'gh-pages' / (root)"
echo "   - Custom domain: app.movimentovoz.com.br"
echo "   - Marque: Enforce HTTPS"
echo ""
echo "2️⃣  Configurar DNS no Registro.br:"
echo "   - Tipo: CNAME"
echo "   - Host: app"
echo "   - Destino: adnexpert.github.io."
echo "   - TTL: 3600"
echo ""
echo "3️⃣  Aguardar propagação DNS (15 min - 48h)"
echo ""
echo "4️⃣  Testar URLs:"
echo "   - GitHub Pages: https://adnexpert.github.io/movimento-voz/"
echo "   - Domínio personalizado: https://app.movimentovoz.com.br"
echo ""
print_success "Consulte GUIA_COMPLETO_DEPLOYMENT.md para detalhes!"
echo ""
