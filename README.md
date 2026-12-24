@'
# TP DevOps

## Équipe
- A : Le Capitaine (application et dépôt Git), ikmed-lab
- B : Le Maître des Conteneurs, ABIR1333
- C : Le Gardien du Pipeline, fatimazahra925
- D : L'Architecte du Cloud, Marwa057

## Commandes Python (Windows)
    python -m venv .venv
    .venv\Scripts\activate
    pip install -r requirements.txt -r requirements-dev.txt
    python -m pytest
    python app.py
'@ | Set-Content README.md -Encoding utf8