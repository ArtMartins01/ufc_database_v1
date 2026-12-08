"""Formularios para inserir registros nas tabelas do banco UFC."""

import psycopg
from flask import Blueprint, current_app, flash, redirect, render_template, request, url_for

from app.repositories.cadastros_repository import listar_opcoes_cadastro
from app.services import cadastros_service as service

cadastros_bp = Blueprint("cadastros", __name__)


def _salvar(funcao, mensagem_sucesso):
    """Executa um cadastro e aplica o padrao Post/Redirect/Get."""
    try:
        funcao(request.form)
        flash(mensagem_sucesso, "success")
    except ValueError as erro:
        flash(str(erro), "error")
    except psycopg.IntegrityError:
        # Inclui duplicidade de chave composta e referencias inexistentes.
        current_app.logger.info("O PostgreSQL rejeitou um cadastro por restricao de integridade.")
        flash(
            "O registro nao foi salvo. Verifique se as referencias selecionadas existem "
            "e se esse relacionamento ja nao foi cadastrado.",
            "error",
        )
    return redirect(url_for("cadastros.index"))


@cadastros_bp.get("/cadastros")
def index():
    opcoes = listar_opcoes_cadastro()
    return render_template("cadastros.html", opcoes=opcoes)


@cadastros_bp.post("/cadastros/paises")
def paises():
    return _salvar(lambda dados: service.cadastrar_pais(dados), "Pais cadastrado com sucesso.")


@cadastros_bp.post("/cadastros/categorias")
def categorias():
    return _salvar(lambda dados: service.cadastrar_categoria(dados), "Categoria cadastrada com sucesso.")


@cadastros_bp.post("/cadastros/titulos")
def titulos():
    return _salvar(lambda dados: service.cadastrar_titulo(dados), "Titulo cadastrado com sucesso.")


@cadastros_bp.post("/cadastros/lutadores")
def lutadores():
    return _salvar(lambda dados: service.cadastrar_lutador(dados), "Lutador cadastrado com sucesso.")


@cadastros_bp.post("/cadastros/arbitros")
def arbitros():
    return _salvar(lambda dados: service.cadastrar_arbitro(dados), "Arbitro cadastrado com sucesso.")


@cadastros_bp.post("/cadastros/eventos")
def eventos():
    return _salvar(lambda dados: service.cadastrar_evento(dados), "Evento cadastrado com sucesso.")


@cadastros_bp.post("/cadastros/lutas")
def lutas():
    return _salvar(lambda dados: service.cadastrar_luta(dados), "Luta cadastrada com sucesso.")


@cadastros_bp.post("/cadastros/participacoes")
def participacoes():
    return _salvar(lambda dados: service.cadastrar_participacao(dados), "Participacao cadastrada com sucesso.")


@cadastros_bp.post("/cadastros/odds")
def odds():
    return _salvar(lambda dados: service.cadastrar_odd(dados), "Odd cadastrada com sucesso.")


@cadastros_bp.post("/cadastros/conquistas")
def conquistas():
    return _salvar(lambda dados: service.cadastrar_conquista(dados), "Conquista de titulo cadastrada com sucesso.")


@cadastros_bp.post("/cadastros/lutador-categorias")
def lutador_categorias():
    return _salvar(
        lambda dados: service.cadastrar_lutador_categoria(dados),
        "Categoria adicionada ao historico do lutador com sucesso.",
    )
