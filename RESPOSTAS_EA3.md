# Respostas - 3ª Experiência de Aprendizagem - Colaborar

## Passo 1 (UA9) - Diferenças entre SQL e NoSQL

### Estrutura de Dados Relacional (SQL)

**Características:**
- Utiliza tabelas com linhas e colunas
- Relacionamentos entre tabelas através de chaves estrangeiras
- Esquema rígido e pré-definido
- Suporta ACID (Atomicidade, Consistência, Isolamento, Durabilidade)

**Vantagens:**
- Integridade referencial garantida
- Consultas complexas com JOINs eficientes
- Padronização e maturidade da tecnologia
- Transações ACID garantem consistência dos dados
- Ideal para dados estruturados e relacionamentos complexos

**Desvantagens:**
- Escalabilidade horizontal limitada
- Esquema fixo dificulta mudanças estruturais
- Pode ser mais lento para grandes volumes de dados não estruturados
- Requer planejamento prévio do esquema

### Estrutura de Dados Não Relacional (NoSQL)

**Características:**
- Armazena dados em formatos flexíveis (documentos, chave-valor, grafos, colunas)
- Sem esquema fixo (schema-less)
- Escalabilidade horizontal facilitada
- Tipos: Documento (MongoDB), Chave-Valor (Redis), Coluna (Cassandra), Grafo (Neo4j)

**Vantagens:**
- Alta escalabilidade horizontal
- Flexibilidade no esquema de dados
- Melhor performance para grandes volumes de dados
- Ideal para dados não estruturados ou semi-estruturados
- Facilita desenvolvimento ágil

**Desvantagens:**
- Menor consistência (eventual consistency)
- Sem suporte nativo a JOINs complexos
- Menor maturidade em algumas tecnologias
- Pode ser mais difícil garantir integridade referencial
- Curva de aprendizado para desenvolvedores acostumados com SQL

### Quando usar cada um?

- **SQL**: Aplicações financeiras, sistemas de gestão empresarial, quando há necessidade de transações complexas e integridade referencial crítica.
- **NoSQL**: Aplicações web modernas, big data, sistemas de IoT, quando há necessidade de escalabilidade horizontal e flexibilidade no esquema.

---

## Passo 2 (UA10) - JSON equivalente à tabela

```json
{
  "usuarios": [
    {
      "nome": "Carlos",
      "email": "carlos@email.com"
    },
    {
      "nome": "João",
      "email": "joão@email.com"
    }
  ]
}
```

**Observação:** O JSON acima representa a estrutura de dados da tabela. Na API Django REST Framework (Passo 3), os dados serão retornados no formato JSON através do endpoint `/api/usuarios/`.

---

## Passo 3 (UA11) - API Django REST Framework

A API foi implementada e está disponível no projeto. Consulte o README.md para instruções de instalação e uso.

**Endpoint principal:** `http://localhost:8000/api/usuarios/`

A API retorna os dados no formato JSON conforme especificado no Passo 2.

---

## Passo 4 (UA12) - Fluxo de Autenticação com JWT

### O que é JWT?

JSON Web Token (JWT) é um padrão aberto (RFC 7519) que define uma forma compacta e autônoma de transmitir informações de forma segura entre partes como um objeto JSON.

### Fluxo de Autenticação com JWT:

1. **Login do Usuário:**
   - O usuário envia suas credenciais (usuário e senha) para o servidor através de um endpoint de autenticação (ex: `/api/login/`).

2. **Validação das Credenciais:**
   - O servidor valida as credenciais no banco de dados.
   - Se as credenciais forem válidas, o servidor prossegue. Caso contrário, retorna um erro de autenticação.

3. **Geração do Token:**
   - Após validação bem-sucedida, o servidor gera um JWT contendo:
     - **Header (Cabeçalho):** Define o tipo de token (JWT) e o algoritmo de assinatura (ex: HS256, RS256).
     - **Payload (Carga útil):** Contém as informações do usuário (claims), como ID, nome, permissões, e metadados (iat - issued at, exp - expiration).
     - **Signature (Assinatura):** Criada usando o header, payload e uma chave secreta, garantindo que o token não foi alterado.

4. **Envio do Token ao Cliente:**
   - O servidor retorna o JWT para o cliente (geralmente no corpo da resposta ou em um cookie HTTP-only).

5. **Armazenamento no Cliente:**
   - O cliente armazena o token (geralmente no localStorage, sessionStorage ou em um cookie).

6. **Requisições Autenticadas:**
   - Em requisições subsequentes, o cliente envia o JWT no cabeçalho HTTP:
     ```
     Authorization: Bearer <token>
     ```

7. **Validação do Token:**
   - O servidor recebe o token, verifica a assinatura usando a chave secreta.
   - Valida a expiração (campo `exp`).
   - Extrai as informações do usuário do payload.

8. **Resposta:**
   - Se o token for válido, o servidor processa a requisição e retorna os dados solicitados.
   - Se o token for inválido ou expirado, o servidor retorna um erro 401 (Unauthorized).

9. **Renovação do Token (Opcional):**
   - Para melhorar a segurança, pode-se implementar refresh tokens que permitem obter um novo access token sem precisar fazer login novamente.

### Vantagens do JWT:

- **Stateless (Sem estado):** O servidor não precisa armazenar sessões, tornando a aplicação mais escalável.
- **Portabilidade:** O token pode ser usado em diferentes domínios e serviços (microserviços).
- **Segurança:** A assinatura garante que o token não foi alterado.
- **Eficiência:** Reduz a necessidade de consultas ao banco de dados para validar autenticação.

### Considerações de Segurança:

- Tokens devem ter tempo de expiração curto.
- Usar HTTPS para transmitir tokens.
- Não armazenar informações sensíveis no payload (pois pode ser decodificado, apenas não pode ser alterado).
- Implementar refresh tokens para renovação segura.

