"""Consultas SQL relacionadas aos lutadores."""

from app.database import get_connection


def listar_lutadores(termo="", categoria=""):
    """Lista lutadores, pais, categorias historicas e resultados agregados."""
    sql = """
        SELECT
            lu.id_lutador AS id,
            lu.nome,
            COALESCE(lu.apelido, '') AS apelido,
            pa.nome AS pais,
            COALESCE(STRING_AGG(DISTINCT ca.nome, ', '), 'Nao informado') AS categoria,
            COUNT(DISTINCT pa_luta.id_luta) FILTER (WHERE pa_luta.resultado = 'VITORIA') AS vitorias,
            COUNT(DISTINCT pa_luta.id_luta) FILTER (WHERE pa_luta.resultado = 'DERROTA') AS derrotas,
            COUNT(DISTINCT pa_luta.id_luta) FILTER (WHERE pa_luta.resultado = 'EMPATE') AS empates
        FROM lutador lu
        JOIN pais pa ON pa.id_pais = lu.id_pais
        LEFT JOIN lutador_categoria lc ON lc.id_lutador = lu.id_lutador
        LEFT JOIN categoria ca ON ca.id_categoria = lc.id_categoria
        LEFT JOIN participacao pa_luta ON pa_luta.id_lutador = lu.id_lutador
        WHERE (%s = '' OR lu.nome ILIKE %s OR COALESCE(lu.apelido, '') ILIKE %s)
          AND (%s = '' OR EXISTS (
                SELECT 1
                FROM lutador_categoria lc_f
                JOIN categoria ca_f ON ca_f.id_categoria = lc_f.id_categoria
                WHERE lc_f.id_lutador = lu.id_lutador AND ca_f.nome = %s
          ))
        GROUP BY lu.id_lutador, lu.nome, lu.apelido, pa.nome
        ORDER BY lu.nome
    """
    termo_like = f"%{termo.strip()}%"
    with get_connection() as conn:
        return conn.execute(
            sql, (termo.strip(), termo_like, termo_like, categoria.strip(), categoria.strip())
        ).fetchall()


def buscar_lutador_por_id(lutador_id):
    """Busca os dados de um lutador e suas estatisticas pelo identificador."""
    sql = """
        SELECT
            lu.id_lutador AS id, lu.nome, COALESCE(lu.apelido, '') AS apelido,
            pa.nome AS pais, lu.altura, lu.peso, lu.envergadura, lu.data_nascimento,
            COALESCE(STRING_AGG(DISTINCT ca.nome, ', '), 'Nao informado') AS categoria,
            COUNT(DISTINCT p.id_luta) FILTER (WHERE p.resultado = 'VITORIA') AS vitorias,
            COUNT(DISTINCT p.id_luta) FILTER (WHERE p.resultado = 'DERROTA') AS derrotas,
            COUNT(DISTINCT p.id_luta) FILTER (WHERE p.resultado = 'EMPATE') AS empates
        FROM lutador lu
        JOIN pais pa ON pa.id_pais = lu.id_pais
        LEFT JOIN lutador_categoria lc ON lc.id_lutador = lu.id_lutador
        LEFT JOIN categoria ca ON ca.id_categoria = lc.id_categoria
        LEFT JOIN participacao p ON p.id_lutador = lu.id_lutador
        WHERE lu.id_lutador = %s
        GROUP BY lu.id_lutador, pa.nome
    """
    with get_connection() as conn:
        return conn.execute(sql, (lutador_id,)).fetchone()


def listar_nomes_categorias():
    """Retorna nomes de categorias nas quais ha historico de competicao."""
    sql = """
        SELECT DISTINCT c.nome
        FROM categoria c
        JOIN lutador_categoria lc ON lc.id_categoria = c.id_categoria
        ORDER BY c.nome
    """
    with get_connection() as conn:
        return [row["nome"] for row in conn.execute(sql).fetchall()]
