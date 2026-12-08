"""Rota da pagina inicial."""

from flask import Blueprint, render_template
from app.repositories.lutadores_repository import listar_lutadores
from app.repositories.catalogo_repository import obter_indicadores

home_bp = Blueprint("home", __name__)


@home_bp.route("/")
def index():
    """Exibe indicadores e os tres primeiros lutadores cadastrados."""
    indicadores = obter_indicadores()
    destaques = listar_lutadores()[:3]
    return render_template("index.html", indicadores=indicadores, destaques=destaques)
