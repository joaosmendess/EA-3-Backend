# 3ª Experiência de Aprendizagem - Colaborar

Projeto Django REST Framework para implementação da API de usuários conforme especificado na 3ª EA.

## 📋 Estrutura do Projeto

```
EA/
├── ea3_colaborar/          # Configurações do projeto Django
│   ├── settings.py
│   ├── urls.py
│   └── ...
├── usuarios/                # App de usuários
│   ├── models.py           # Modelo Usuario
│   ├── serializers.py      # Serializer para JSON
│   ├── views.py            # ViewSet da API
│   └── urls.py             # URLs da API
├── manage.py
├── requirements.txt
└── README.md
```

## 🚀 Instalação e Configuração

### Pré-requisitos

- Python 3.8 ou superior
- pip (gerenciador de pacotes Python)

### Passos para Instalação

1. **Criar ambiente virtual (recomendado):**

```bash
python -m venv venv
```

2. **Ativar o ambiente virtual:**

**Windows:**
```bash
venv\Scripts\activate
```

**Linux/Mac:**
```bash
source venv/bin/activate
```

3. **Instalar dependências:**

```bash
pip install -r requirements.txt
```

4. **Aplicar migrações do banco de dados:**

```bash
python manage.py migrate
```

5. **Popular o banco de dados com os usuários do Passo 2:**

```bash
python manage.py popular_usuarios
```

6. **Iniciar o servidor de desenvolvimento:**

```bash
python manage.py runserver
```

O servidor estará disponível em: `http://localhost:8000`

## 📡 Endpoints da API

### Listar todos os usuários

**GET** `http://localhost:8000/api/usuarios/`

**Resposta:**
```json
[
  {
    "id": 1,
    "nome": "Carlos",
    "email": "carlos@email.com"
  },
  {
    "id": 2,
    "nome": "João",
    "email": "joão@email.com"
  }
]
```

### Obter um usuário específico

**GET** `http://localhost:8000/api/usuarios/{id}/`

**Exemplo:** `http://localhost:8000/api/usuarios/1/`

**Resposta:**
```json
{
  "id": 1,
  "nome": "Carlos",
  "email": "carlos@email.com"
}
```

### Criar um novo usuário

**POST** `http://localhost:8000/api/usuarios/`

**Body (JSON):**
```json
{
  "nome": "Maria",
  "email": "maria@email.com"
}
```

### Atualizar um usuário

**PUT** `http://localhost:8000/api/usuarios/{id}/`

**Body (JSON):**
```json
{
  "nome": "Carlos Silva",
  "email": "carlos@email.com"
}
```

### Deletar um usuário

**DELETE** `http://localhost:8000/api/usuarios/{id}/`

## 🧪 Testando a API

### Usando cURL

**Listar usuários:**
```bash
curl http://localhost:8000/api/usuarios/
```

**Criar usuário:**
```bash
curl -X POST http://localhost:8000/api/usuarios/ \
  -H "Content-Type: application/json" \
  -d '{"nome": "Maria", "email": "maria@email.com"}'
```

### Usando Python (requests)

```python
import requests

# Listar usuários
response = requests.get('http://localhost:8000/api/usuarios/')
print(response.json())

# Criar usuário
novo_usuario = {
    "nome": "Maria",
    "email": "maria@email.com"
}
response = requests.post('http://localhost:8000/api/usuarios/', json=novo_usuario)
print(response.json())
```

### Usando Navegador

Acesse diretamente no navegador:
- `http://localhost:8000/api/usuarios/` - Lista todos os usuários

## 📝 Respostas dos Passos

Consulte o arquivo `RESPOSTAS_EA3.md` para as respostas detalhadas dos:
- **Passo 1:** Diferenças entre SQL e NoSQL
- **Passo 2:** JSON equivalente à tabela
- **Passo 4:** Fluxo de autenticação JWT

## 🔧 Comandos Úteis

### Acessar o Django Admin

1. Criar superusuário:
```bash
python manage.py createsuperuser
```

2. Acessar: `http://localhost:8000/admin/`

### Verificar migrações pendentes

```bash
python manage.py makemigrations
```

### Acessar shell do Django

```bash
python manage.py shell
```

## 📚 Tecnologias Utilizadas

- **Django 4.2.7** - Framework web Python
- **Django REST Framework 3.14.0** - Framework para criação de APIs REST
- **django-cors-headers 4.3.0** - Middleware para CORS

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais na 3ª Experiência de Aprendizagem.

