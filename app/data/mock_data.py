"""Dados demonstrativos temporários; serão substituídos pelo banco SQL."""

LUTADORES = [
    {
        "id": 1, "nome": "Alex Pereira", "apelido": "Poatan",
        "pais": "Brasil", "categoria": "Meio-pesado",
        "vitorias": 12, "derrotas": 3, "empates": 0,
        "nocautes": 8, "imagem": "https://placehold.co/600x800/171717/ffffff?text=Alex+Pereira",
        "descricao": "Ex-campeão do peso-médio e do meio-pesado. Dados ilustrativos."
    },
    {
        "id": 2, "nome": "Charles Oliveira", "apelido": "Do Bronx",
        "pais": "Brasil", "categoria": "Leve",
        "vitorias": 35, "derrotas": 11, "empates": 0,
        "nocautes": 10, "imagem": "https://placehold.co/600x800/171717/ffffff?text=Charles+Oliveira",
        "descricao": "Ex-campeão peso-leve e recordista de finalizações. Dados ilustrativos."
    },
    {
        "id": 3, "nome": "Jon Jones", "apelido": "Bones",
        "pais": "Estados Unidos", "categoria": "Pesado",
        "vitorias": 27, "derrotas": 1, "empates": 0,
        "nocautes": 10, "imagem": "https://placehold.co/600x800/171717/ffffff?text=Jon+Jones",
        "descricao": "Ex-campeão meio-pesado e campeão peso-pesado. Dados ilustrativos."
    },
    {
        "id": 4, "nome": "Valentina Shevchenko", "apelido": "Bullet",
        "pais": "Quirguistão", "categoria": "Mosca feminino",
        "vitorias": 23, "derrotas": 4, "empates": 1,
        "nocautes": 8, "imagem": "https://placehold.co/600x800/171717/ffffff?text=Valentina",
        "descricao": "Referência histórica do peso-mosca feminino. Dados ilustrativos."
    },
    {
        "id": 5, "nome": "Max Holloway", "apelido": "Blessed",
        "pais": "Estados Unidos", "categoria": "Leve",
        "vitorias": 26, "derrotas": 8, "empates": 0,
        "nocautes": 12, "imagem": "https://placehold.co/600x800/171717/ffffff?text=Max+Holloway",
        "descricao": "Ex-campeão peso-pena. Dados ilustrativos."
    },
    {
        "id": 6, "nome": "Amanda Nunes", "apelido": "The Lioness",
        "pais": "Brasil", "categoria": "Galo feminino",
        "vitorias": 23, "derrotas": 5, "empates": 0,
        "nocautes": 13, "imagem": "https://placehold.co/600x800/171717/ffffff?text=Amanda+Nunes",
        "descricao": "Ex-campeã peso-galo e peso-pena. Dados ilustrativos."
    },
]

CATEGORIAS = [
    {"nome": "Mosca", "limite": "até 56,7 kg", "tipo": "Masculino"},
    {"nome": "Galo", "limite": "até 61,2 kg", "tipo": "Masculino"},
    {"nome": "Pena", "limite": "até 65,8 kg", "tipo": "Masculino"},
    {"nome": "Leve", "limite": "até 70,3 kg", "tipo": "Masculino"},
    {"nome": "Meio-médio", "limite": "até 77,1 kg", "tipo": "Masculino"},
    {"nome": "Médio", "limite": "até 83,9 kg", "tipo": "Masculino"},
    {"nome": "Meio-pesado", "limite": "até 93,0 kg", "tipo": "Masculino"},
    {"nome": "Pesado", "limite": "até 120,2 kg", "tipo": "Masculino"},
    {"nome": "Palha", "limite": "até 52,2 kg", "tipo": "Feminino"},
    {"nome": "Mosca", "limite": "até 56,7 kg", "tipo": "Feminino"},
    {"nome": "Galo", "limite": "até 61,2 kg", "tipo": "Feminino"},
]

LUTAS = [
    {"id": 101, "evento": "UFC — Evento demonstrativo", "data": "2025-01-01",
     "lutador_a": "Alex Pereira", "lutador_b": "Adversário A",
     "categoria": "Meio-pesado", "resultado": "Vitória", "metodo": "Nocaute"},
    {"id": 102, "evento": "UFC — Evento demonstrativo", "data": "2025-01-02",
     "lutador_a": "Charles Oliveira", "lutador_b": "Adversário B",
     "categoria": "Leve", "resultado": "Vitória", "metodo": "Finalização"},
    {"id": 103, "evento": "UFC — Evento demonstrativo", "data": "2025-01-03",
     "lutador_a": "Max Holloway", "lutador_b": "Adversário C",
     "categoria": "Pena", "resultado": "Decisão", "metodo": "Decisão unânime"},
]
