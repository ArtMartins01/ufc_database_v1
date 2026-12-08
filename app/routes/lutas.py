"""Rotas de consulta de lutas."""

from flask import Blueprint, render_template, request

from app.repositories.catalogo_repository import (
    listar_lutas,
    listar_nomes_lutadores
)

lutas_bp = Blueprint("lutas", __name__)


@lutas_bp.route("/lutas")
def listar():
    """
    Exibe as lutas cadastradas e permite pesquisar
    o histórico de um lutador específico.
    """

    # Recebe o nome enviado pelo formulário de pesquisa.
    nome_lutador = request.args.get("lutador", "").strip()

    # Busca as lutas utilizando o filtro informado.
    lutas = listar_lutas(nome_lutador)

    # Recupera os nomes para sugerir no campo de pesquisa.
    nomes_lutadores = listar_nomes_lutadores()

    return render_template(
        "lutas.html",
        lutas=lutas,
        nomes_lutadores=nomes_lutadores,
        nome_lutador=nome_lutador
    )
