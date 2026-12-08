"""Regras e filtros relacionados aos lutadores."""

from app.repositories.lutadores_repository import (
    listar_lutadores, buscar_lutador_por_id, listar_nomes_categorias
)


def obter_lutadores(termo="", categoria=""):
    """Delega a busca e os filtros ao repositorio SQL."""
    return listar_lutadores(termo, categoria)


def obter_lutador(lutador_id):
    """Obtém um lutador individual pelo identificador."""
    return buscar_lutador_por_id(lutador_id)


def obter_categorias_com_lutadores():
    """Lista categorias usadas no filtro da pagina de lutadores."""
    return listar_nomes_categorias()
