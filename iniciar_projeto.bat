@echo off
echo ========================================
echo Iniciando projeto Django REST Framework
echo ========================================
echo.

REM Verificar se o ambiente virtual existe
if not exist "venv\" (
    echo Criando ambiente virtual...
    python -m venv venv
    echo.
)

REM Ativar ambiente virtual
echo Ativando ambiente virtual...
call venv\Scripts\activate.bat
echo.

REM Instalar dependências
echo Instalando dependencias...
pip install -r requirements.txt
echo.

REM Aplicar migrações
echo Aplicando migracoes do banco de dados...
python manage.py migrate
echo.

REM Popular banco de dados
echo Populando banco de dados com usuarios...
python manage.py popular_usuarios
echo.

echo ========================================
echo Projeto configurado com sucesso!
echo ========================================
echo.
echo Para iniciar o servidor, execute:
echo   python manage.py runserver
echo.
echo A API estara disponivel em:
echo   http://localhost:8000/api/usuarios/
echo.
pause

