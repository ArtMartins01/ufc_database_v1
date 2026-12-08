"""Rotas de listagem e detalhes de lutadores."""

from flask import Blueprint, render_template, request, abort
from app.services.lutadores_service import (
    obter_lutadores, obter_lutador, obter_categorias_com_lutadores
)

lutadores_bp = Blueprint("lutadores", __name__)


@lutadores_bp.route("/lutadores")
def listar():
    termo = request.args.get("q", "")
    categoria = request.args.get("categoria", "")
    lutadores = obter_lutadores(termo, categoria)
    categorias = obter_categorias_com_lutadores()
    return render_template(
        "lutadores.html", lutadores=lutadores, categorias=categorias,
        termo=termo, categoria_selecionada=categoria
    )


@lutadores_bp.route("/lutadores/<int:lutador_id>")
def detalhes(lutador_id):
    lutador = obter_lutador(lutador_id)
    if lutador is None:
        abort(404)
    return render_template("lutador_detalhes.html", lutador=lutador)
