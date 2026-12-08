# UFC Database — Flask + PostgreSQL

Aplicação web local para consultar lutadores, lutas e categorias armazenados no PostgreSQL. A interface da versão inicial foi preservada e a camada de repositórios passou a executar SQL com psycopg 3.

## Requisitos
- Python 3.10 ou superior
- PostgreSQL em execução
- Banco `ufc_database` com as tabelas criadas pelo script SQL do projeto

## Configuração no Windows / PowerShell

1. Ative o ambiente virtual já utilizado no projeto:

```powershell
.venv\Scripts\Activate.ps1
```

Se o ambiente ainda não existir:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

2. Instale as dependências atualizadas:

```powershell
python -m pip install -r requirements.txt
```

3. Crie o arquivo `.env` na raiz do projeto, copiando `.env.example`. Edite `DATABASE_URL` com o usuario e a senha definidos na instalacao do PostgreSQL. Exemplo:

```text
DATABASE_URL=postgresql://postgres:SUA_SENHA@localhost:5432/ufc_database
```

Nao coloque aspas e nao compartilhe o arquivo `.env`. Ele esta listado no `.gitignore`.

4. Execute a aplicacao:

```powershell
python run.py
```

5. Acesse `http://127.0.0.1:5000`.
6. Abra a opcao **Cadastros** no menu para inserir dados pelas telas do sistema.

## Estrutura
- `app/database.py`: cria conexoes com PostgreSQL.
- `app/repositories/`: consultas SQL.
- `app/services/`: regras de consulta.
- `app/routes/`: rotas HTTP do Flask.
- `app/templates/`: paginas HTML/Jinja.
- `app/static/`: arquivos CSS.
- `.env`: configuracao local da conexao (nao versionar).

## Importante
- O codigo foi alinhado ao esquema SQL criado para o MER UFC.
- O banco precisa conter registros para as paginas exibirem conteudo. Se as tabelas estiverem vazias, a aplicacao mostrara estados vazios e contadores iguais a zero.
- O MER nao possui campos de imagem, descricao do lutador nem total de nocautes; esses dados foram retirados da interface para nao exibir informacoes ficticias.
- A aplicacao nao cria o banco nem as tabelas: isso ja foi feito no PostgreSQL com o script SQL.

## Cadastro de dados pela pagina web

A pagina `/cadastros` possui formularios para inserir registros nas 11 tabelas do MER: pais, categoria, titulo, lutador, arbitro, evento, luta, participacao, odd, conquista_de_titulo e lutador_categoria. As listas suspensas carregam os identificadores ja existentes no PostgreSQL.

Ordem recomendada: primeiro cadastre paises, categorias e titulos; depois lutadores, arbitros e eventos; em seguida lutas; por fim participacoes, odds, conquistas e historico de categorias. Ao cadastrar uma luta pela interface, seu primeiro participante e inserido na mesma transacao para respeitar a cardinalidade minima de uma participacao por luta. Participantes adicionais podem ser inseridos pelo formulario Participacao.

Os formularios validam os campos obrigatorios e formatos basicos. As chaves estrangeiras e chaves primarias compostas continuam sendo validadas pelo PostgreSQL. Se um relacionamento ja existir ou uma referencia for invalida, a pagina apresenta uma mensagem de erro.

A funcionalidade implementa inclusao de registros (INSERT). Edicao e exclusao nao fazem parte desta versao.
