"""Rota de consulta de categorias."""

from flask import Blueprint, render_template
from app.repositories.catalogo_repository import listar_categorias

categorias_bp = Blueprint("categorias", __name__)


@categorias_bp.route("/categorias")
def listar():
    return render_template("categorias.html", categorias=listar_categorias())
