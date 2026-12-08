"""Ponto de entrada da aplicação UFC Database."""

from app import create_app

app = create_app()

if __name__ == "__main__":
    # debug=True facilita o desenvolvimento local. Não usar em produção.
    app.run(debug=True)
