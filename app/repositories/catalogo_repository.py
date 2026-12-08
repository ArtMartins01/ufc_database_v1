"""Consultas SQL para categorias, lutas e indicadores da pagina inicial."""

from app.database import get_connection


def listar_categorias():
    sql = """
        SELECT id_categoria AS id, nome, peso_limite AS limite, descricao
        FROM categoria ORDER BY peso_limite, nome
    """
    with get_connection() as conn:
        return conn.execute(sql).fetchall()
    
def listar_nomes_lutadores():
    """
    Retorna os nomes dos lutadores cadastrados.
    Esses nomes serão utilizados como sugestões na pesquisa.
    """

    sql = """
        SELECT nome
        FROM lutador
        ORDER BY nome;
    """

    with get_connection() as conn:
        return [
            row["nome"]
            for row in conn.execute(sql).fetchall()
        ]

def listar_lutas(nome_lutador=""):
    """
    Lista as lutas cadastradas.
    Caso um nome seja informado, retorna somente as lutas
    das quais aquele lutador participou.

    A consulta também mantém os demais participantes,
    permitindo visualizar o adversário.
    """

    sql = """
        SELECT
            l.id_luta AS id,
            l.data_luta AS data,
            l.metodo_finalizacao AS metodo,
            l.duracao,
            l.num_rounds,
            e.nome AS evento,
            c.nome AS categoria,
            a.nome AS arbitro,
            lu.nome AS nome_lutador,
            p.resultado

        FROM luta l

        JOIN evento e
            ON e.id_evento = l.id_evento

        JOIN categoria c
            ON c.id_categoria = l.id_categoria

        JOIN arbitro a
            ON a.id_arbitro = l.id_arbitro

        LEFT JOIN participacao p
            ON p.id_luta = l.id_luta

        LEFT JOIN lutador lu
            ON lu.id_lutador = p.id_lutador

        WHERE (
            %s = ''
            OR EXISTS (
                SELECT 1
                FROM participacao p_filtro

                JOIN lutador l_filtro
                    ON l_filtro.id_lutador = p_filtro.id_lutador

                WHERE p_filtro.id_luta = l.id_luta
                  AND l_filtro.nome ILIKE %s
            )
        )

        ORDER BY
            l.data_luta DESC,
            l.id_luta,
            lu.nome;
    """

    # Prepara o termo de pesquisa.
    termo = nome_lutador.strip()
    termo_like = f"%{termo}%"

    # Executa a consulta SQL no PostgreSQL.
    with get_connection() as conn:
        rows = conn.execute(
            sql,
            (termo, termo_like)
        ).fetchall()

    # Agrupa os participantes de cada luta.
    lutas = {}

    for row in rows:

        luta_id = row["id"]

        if luta_id not in lutas:
            lutas[luta_id] = {
                "id": luta_id,
                "data": row["data"],
                "metodo": row["metodo"],
                "duracao": row["duracao"],
                "num_rounds": row["num_rounds"],
                "evento": row["evento"],
                "categoria": row["categoria"],
                "arbitro": row["arbitro"],
                "participantes": []
            }

        if row["nome_lutador"] is not None:
            lutas[luta_id]["participantes"].append({
                "nome": row["nome_lutador"],
                "resultado": row["resultado"]
            })

    return list(lutas.values())


def obter_indicadores():
    sql = """
        SELECT
            (SELECT COUNT(*) FROM lutador) AS total_lutadores,
            (SELECT COUNT(*) FROM categoria) AS total_categorias,
            (SELECT COUNT(*) FROM luta) AS total_lutas
    """
    with get_connection() as conn:
        return conn.execute(sql).fetchone()
