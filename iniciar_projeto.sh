#!/bin/bash

echo "========================================"
echo "Iniciando projeto Django REST Framework"
echo "========================================"
echo ""

# Verificar se o ambiente virtual existe
if [ ! -d "venv" ]; then
    echo "Criando ambiente virtual..."
    python3 -m venv venv
    echo ""
fi

# Ativar ambiente virtual
echo "Ativando ambiente virtual..."
source venv/bin/activate
echo ""

# Instalar dependências
echo "Instalando dependências..."
pip install -r requirements.txt
echo ""

# Aplicar migrações
echo "Aplicando migrações do banco de dados..."
python manage.py migrate
echo ""

# Popular banco de dados
echo "Populando banco de dados com usuários..."
python manage.py popular_usuarios
echo ""

echo "========================================"
echo "Projeto configurado com sucesso!"
echo "========================================"
echo ""
echo "Para iniciar o servidor, execute:"
echo "  python manage.py runserver"
echo ""
echo "A API estará disponível em:"
echo "  http://localhost:8000/api/usuarios/"
echo ""

