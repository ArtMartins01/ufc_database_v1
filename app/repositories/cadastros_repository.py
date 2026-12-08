"""Operacoes de INSERT e consultas de apoio aos formularios de cadastro."""

from app.database import get_connection


def listar_opcoes_cadastro():
    """Carrega os registros usados nos campos SELECT dos formularios."""
    consultas = {
        "paises": "SELECT id_pais AS id, nome FROM pais ORDER BY nome",
        "categorias": "SELECT id_categoria AS id, nome FROM categoria ORDER BY nome",
        "lutadores": "SELECT id_lutador AS id, nome FROM lutador ORDER BY nome",
        "eventos": "SELECT id_evento AS id, nome, data_evento FROM evento ORDER BY data_evento DESC, nome",
        "arbitros": "SELECT id_arbitro AS id, nome FROM arbitro ORDER BY nome",
        "titulos": "SELECT id_titulo AS id, nome FROM titulo ORDER BY nome",
        "lutas": """
            SELECT l.id_luta AS id, l.data_luta, e.nome AS evento
            FROM luta l
            JOIN evento e ON e.id_evento = l.id_evento
            ORDER BY l.data_luta DESC, l.id_luta DESC
        """,
        "participacoes": """
            SELECT p.id_luta, p.id_lutador, l.data_luta,
                   e.nome AS evento, lu.nome AS lutador
            FROM participacao p
            JOIN luta l ON l.id_luta = p.id_luta
            JOIN evento e ON e.id_evento = l.id_evento
            JOIN lutador lu ON lu.id_lutador = p.id_lutador
            ORDER BY l.data_luta DESC, e.nome, lu.nome
        """,
    }

    with get_connection() as conn:
        return {
            nome: conn.execute(sql).fetchall()
            for nome, sql in consultas.items()
        }


def inserir_pais(nome, sigla):
    with get_connection() as conn:
        conn.execute(
            "INSERT INTO pais (nome, sigla) VALUES (%s, %s)",
            (nome, sigla),
        )


def inserir_categoria(nome, peso_limite, descricao):
    with get_connection() as conn:
        conn.execute(
            "INSERT INTO categoria (nome, peso_limite, descricao) VALUES (%s, %s, %s)",
            (nome, peso_limite, descricao),
        )


def inserir_titulo(nome, descricao):
    with get_connection() as conn:
        conn.execute(
            "INSERT INTO titulo (nome, descricao) VALUES (%s, %s)",
            (nome, descricao),
        )


def inserir_lutador(nome, apelido, altura, peso, envergadura, id_pais, data_nascimento):
    with get_connection() as conn:
        conn.execute(
            """INSERT INTO lutador
               (nome, apelido, altura, peso, envergadura, id_pais, data_nascimento)
               VALUES (%s, %s, %s, %s, %s, %s, %s)""",
            (nome, apelido, altura, peso, envergadura, id_pais, data_nascimento),
        )


def inserir_arbitro(nome, id_pais, data_nascimento):
    with get_connection() as conn:
        conn.execute(
            "INSERT INTO arbitro (nome, id_pais, data_nascimento) VALUES (%s, %s, %s)",
            (nome, id_pais, data_nascimento),
        )


def inserir_evento(nome, data_evento, arena, id_pais, cidade):
    with get_connection() as conn:
        conn.execute(
            """INSERT INTO evento (nome, data_evento, arena, id_pais, cidade)
               VALUES (%s, %s, %s, %s, %s)""",
            (nome, data_evento, arena, id_pais, cidade),
        )


def inserir_luta_com_participante(
    metodo_finalizacao, duracao, num_rounds, data_luta, peso_combinado,
    id_evento, id_categoria, id_arbitro, id_lutador, resultado, favorito,
):
    """Insere a luta e sua primeira participacao na mesma transacao.

    Assim, pela interface, uma luta nunca e criada sem pelo menos um
    participante, respeitando a cardinalidade minima definida no MER.
    """
    with get_connection() as conn:
        nova_luta = conn.execute(
            """INSERT INTO luta
               (metodo_finalizacao, duracao, num_rounds, data_luta,
                peso_combinado, id_evento, id_categoria, id_arbitro)
               VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
               RETURNING id_luta""",
            (metodo_finalizacao, duracao, num_rounds, data_luta,
             peso_combinado, id_evento, id_categoria, id_arbitro),
        ).fetchone()
        conn.execute(
            """INSERT INTO participacao (id_luta, id_lutador, resultado, favorito)
               VALUES (%s, %s, %s, %s)""",
            (nova_luta["id_luta"], id_lutador, resultado, favorito),
        )


def inserir_participacao(id_luta, id_lutador, resultado, favorito):
    with get_connection() as conn:
        conn.execute(
            """INSERT INTO participacao (id_luta, id_lutador, resultado, favorito)
               VALUES (%s, %s, %s, %s)""",
            (id_luta, id_lutador, resultado, favorito),
        )


def inserir_odd(id_luta, id_lutador, valor_odd, data_registro, casa_aposta):
    with get_connection() as conn:
        conn.execute(
            """INSERT INTO odd
               (id_luta, id_lutador, valor_odd, data_registro, casa_aposta)
               VALUES (%s, %s, %s, %s, %s)""",
            (id_luta, id_lutador, valor_odd, data_registro, casa_aposta),
        )


def inserir_conquista(id_lutador, id_titulo, data_conquista, data_perda):
    with get_connection() as conn:
        conn.execute(
            """INSERT INTO conquista_de_titulo
               (id_lutador, id_titulo, data_conquista, data_perda)
               VALUES (%s, %s, %s, %s)""",
            (id_lutador, id_titulo, data_conquista, data_perda),
        )


def inserir_lutador_categoria(id_lutador, id_categoria):
    with get_connection() as conn:
        conn.execute(
            "INSERT INTO lutador_categoria (id_lutador, id_categoria) VALUES (%s, %s)",
            (id_lutador, id_categoria),
        )
