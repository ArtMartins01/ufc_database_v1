"""Configuracao e criacao da aplicacao Flask."""

import os

from flask import Flask, render_template
from dotenv import load_dotenv
import psycopg


def create_app():
    """Cria a aplicacao, carrega configuracoes e registra as rotas."""
    load_dotenv()  # Carrega variaveis do arquivo .env durante o desenvolvimento local.
    app = Flask(__name__)
    # A chave permite usar mensagens flash apos o envio dos formularios.
    app.secret_key = os.getenv("SECRET_KEY", "chave-local-apenas-para-desenvolvimento")

    from app.routes.home import home_bp
    from app.routes.lutadores import lutadores_bp
    from app.routes.lutas import lutas_bp
    from app.routes.categorias import categorias_bp
    from app.routes.cadastros import cadastros_bp

    app.register_blueprint(home_bp)
    app.register_blueprint(lutadores_bp)
    app.register_blueprint(lutas_bp)
    app.register_blueprint(categorias_bp)
    app.register_blueprint(cadastros_bp)

    @app.errorhandler(psycopg.Error)
    def erro_banco(error):
        """Mostra uma mensagem amigavel quando uma consulta ao banco falha."""
        app.logger.exception("Erro ao consultar o PostgreSQL: %s", error)
        return render_template("erro_banco.html"), 503

    @app.errorhandler(RuntimeError)
    def erro_configuracao(error):
        """Informa problemas de configuracao da conexao."""
        app.logger.exception("Configuracao do banco invalida: %s", error)
        return render_template("erro_banco.html"), 503

    return app
