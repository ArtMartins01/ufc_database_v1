"""Conexao com o PostgreSQL usando parametros separados.

Usar variaveis separadas evita problemas quando a senha contem caracteres
especiais (por exemplo @, :, / ou #), que precisariam ser codificados
quando estao dentro de uma DATABASE_URL.
"""

import os

import psycopg
from psycopg.rows import dict_row


def get_connection():
    """Abre uma conexao nova com os parametros definidos no arquivo .env."""
    password = os.getenv("DB_PASSWORD")
    if password is None:
        raise RuntimeError(
            "DB_PASSWORD nao foi configurada. Defina as variaveis DB_* no arquivo .env."
        )

    return psycopg.connect(
        host=os.getenv("DB_HOST", "::1"),
        port=int(os.getenv("DB_PORT", "5432")),
        dbname=os.getenv("DB_NAME", "ufc_database"),
        user=os.getenv("DB_USER", "postgres"),
        password=password,
        sslmode=os.getenv("DB_SSLMODE", "prefer"),
        connect_timeout=5,
        row_factory=dict_row,
    )
