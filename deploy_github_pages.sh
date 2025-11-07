#!/bin/bash

# Script de Deploy para GitHub Pages - Movimento Voz
# Este script faz build e deploy automático para GitHub Pages

echo "🚀 Iniciando deploy do Movimento Voz para GitHub Pages..."

# 1. Fazer build da aplicação web
echo "📦 Building Flutter web app..."
flutter build web --release --base-href "/movimento-voz/"

# 2. Preparar branch gh-pages
echo "🌿 Preparando branch gh-pages..."
git checkout -b gh-pages 2>/dev/null || git checkout gh-pages

# 3. Copiar arquivos do build para raiz
echo "📋 Copiando arquivos..."
cp -r build/web/* .

# 4. Adicionar arquivos ao git
echo "📝 Commitando alterações..."
git add .
git commit -m "Deploy: $(date '+%Y-%m-%d %H:%M:%S')"

# 5. Push para GitHub
echo "☁️ Enviando para GitHub..."
git push origin gh-pages --force

# 6. Voltar para branch main
git checkout main

echo "✅ Deploy concluído!"
echo ""
echo "🌐 Seu app estará disponível em:"
echo "   https://SEU-USUARIO.github.io/movimento-voz/"
echo ""
echo "⚙️ Configure no GitHub:"
echo "   1. Vá em Settings > Pages"
echo "   2. Source: Deploy from branch"
echo "   3. Branch: gh-pages / (root)"
echo "   4. Save"
