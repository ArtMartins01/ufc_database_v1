"""Validacoes e conversoes dos dados enviados pelos formularios."""

from datetime import date, datetime, time, timedelta
from decimal import Decimal, InvalidOperation

from app.repositories import cadastros_repository as repository


def _texto(form, campo, rotulo):
    valor = form.get(campo, "").strip()
    if not valor:
        raise ValueError(f"O campo {rotulo} e obrigatorio.")
    return valor


def _texto_opcional(form, campo):
    return form.get(campo, "").strip() or None


def _decimal_opcional(form, campo, rotulo):
    valor = form.get(campo, "").strip()
    if not valor:
        return None
    try:
        numero = Decimal(valor.replace(",", "."))
    except InvalidOperation as exc:
        raise ValueError(f"Informe um numero valido para {rotulo}.") from exc
    if not numero.is_finite() or numero <= 0:
        raise ValueError(f"{rotulo} deve ser um numero finito maior que zero.")
    return numero


def _decimal_obrigatorio(form, campo, rotulo):
    valor = _decimal_opcional(form, campo, rotulo)
    if valor is None:
        raise ValueError(f"O campo {rotulo} e obrigatorio.")
    return valor


def _inteiro(form, campo, rotulo):
    try:
        valor = int(form.get(campo, ""))
    except (TypeError, ValueError) as exc:
        raise ValueError(f"Selecione um valor valido para {rotulo}.") from exc
    if valor <= 0:
        raise ValueError(f"Selecione um valor valido para {rotulo}.")
    return valor


def _data(form, campo, rotulo, obrigatoria=False):
    valor = form.get(campo, "").strip()
    if not valor:
        if obrigatoria:
            raise ValueError(f"O campo {rotulo} e obrigatorio.")
        return None
    try:
        return date.fromisoformat(valor)
    except ValueError as exc:
        raise ValueError(f"Informe uma data valida para {rotulo}.") from exc


def cadastrar_pais(form):
    nome = _texto(form, "nome", "nome")
    sigla = _texto(form, "sigla", "sigla").upper()
    repository.inserir_pais(nome, sigla)


def cadastrar_categoria(form):
    repository.inserir_categoria(
        _texto(form, "nome", "nome"),
        _decimal_obrigatorio(form, "peso_limite", "peso limite"),
        _texto_opcional(form, "descricao"),
    )


def cadastrar_titulo(form):
    repository.inserir_titulo(
        _texto(form, "nome", "nome"), _texto_opcional(form, "descricao")
    )


def cadastrar_lutador(form):
    repository.inserir_lutador(
        _texto(form, "nome", "nome"),
        _texto_opcional(form, "apelido"),
        _decimal_opcional(form, "altura", "altura"),
        _decimal_opcional(form, "peso", "peso"),
        _decimal_opcional(form, "envergadura", "envergadura"),
        _inteiro(form, "id_pais", "pais"),
        _data(form, "data_nascimento", "data de nascimento"),
    )


def cadastrar_arbitro(form):
    repository.inserir_arbitro(
        _texto(form, "nome", "nome"),
        _inteiro(form, "id_pais", "pais"),
        _data(form, "data_nascimento", "data de nascimento"),
    )


def cadastrar_evento(form):
    repository.inserir_evento(
        _texto(form, "nome", "nome"),
        _data(form, "data_evento", "data do evento", obrigatoria=True),
        _texto_opcional(form, "arena"),
        _inteiro(form, "id_pais", "pais"),
        _texto(form, "cidade", "cidade"),
    )


def cadastrar_luta(form):
    duracao_texto = form.get("duracao", "").strip()
    duracao = None
    if duracao_texto:
        try:
            horario = time.fromisoformat(duracao_texto)
            duracao = timedelta(
                hours=horario.hour, minutes=horario.minute,
                seconds=horario.second,
            )
        except ValueError as exc:
            raise ValueError("Informe a duracao no formato HH:MM:SS.") from exc

    try:
        num_rounds = int(form.get("num_rounds", ""))
    except (TypeError, ValueError) as exc:
        raise ValueError("Informe uma quantidade de rounds valida.") from exc
    if num_rounds <= 0:
        raise ValueError("A quantidade de rounds deve ser maior que zero.")

    resultado_inicial = _texto(form, "resultado_inicial", "resultado do primeiro participante").upper()
    resultados_validos = {"VITORIA", "DERROTA", "EMPATE", "NO_CONTEST"}
    if resultado_inicial not in resultados_validos:
        raise ValueError("Selecione um resultado valido para o primeiro participante.")

    repository.inserir_luta_com_participante(
        _texto_opcional(form, "metodo_finalizacao"),
        duracao,
        num_rounds,
        _data(form, "data_luta", "data da luta", obrigatoria=True),
        _decimal_opcional(form, "peso_combinado", "peso combinado"),
        _inteiro(form, "id_evento", "evento"),
        _inteiro(form, "id_categoria", "categoria"),
        _inteiro(form, "id_arbitro", "arbitro"),
        _inteiro(form, "id_lutador_inicial", "primeiro participante"),
        resultado_inicial,
        form.get("favorito_inicial") == "on",
    )


def cadastrar_participacao(form):
    resultado = _texto(form, "resultado", "resultado").upper()
    resultados_validos = {"VITORIA", "DERROTA", "EMPATE", "NO_CONTEST"}
    if resultado not in resultados_validos:
        raise ValueError("Selecione um resultado valido.")
    repository.inserir_participacao(
        _inteiro(form, "id_luta", "luta"),
        _inteiro(form, "id_lutador", "lutador"),
        resultado,
        form.get("favorito") == "on",
    )


def cadastrar_odd(form):
    participacao = _texto(form, "participacao", "participacao")
    try:
        id_luta_texto, id_lutador_texto = participacao.split(":", maxsplit=1)
        id_luta = int(id_luta_texto)
        id_lutador = int(id_lutador_texto)
    except (ValueError, TypeError) as exc:
        raise ValueError("Selecione uma participacao valida.") from exc

    try:
        data_registro = datetime.fromisoformat(
            _texto(form, "data_registro", "data do registro")
        )
    except ValueError as exc:
        raise ValueError("Informe uma data e horario validos para a odd.") from exc

    repository.inserir_odd(
        id_luta,
        id_lutador,
        _decimal_obrigatorio(form, "valor_odd", "valor da odd"),
        data_registro,
        _texto(form, "casa_aposta", "casa de apostas"),
    )


def cadastrar_conquista(form):
    data_conquista = _data(form, "data_conquista", "data da conquista", obrigatoria=True)
    data_perda = _data(form, "data_perda", "data da perda")
    if data_perda and data_perda < data_conquista:
        raise ValueError("A data da perda nao pode ser anterior a data da conquista.")
    repository.inserir_conquista(
        _inteiro(form, "id_lutador", "lutador"),
        _inteiro(form, "id_titulo", "titulo"),
        data_conquista,
        data_perda,
    )


def cadastrar_lutador_categoria(form):
    repository.inserir_lutador_categoria(
        _inteiro(form, "id_lutador", "lutador"),
        _inteiro(form, "id_categoria", "categoria"),
    )
