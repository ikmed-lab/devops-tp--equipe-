# DevOps TP – SmartStage

![CI](https://github.com/ikmed-lab/devops-tp--equipe-/actions/workflows/ci.yml/badge.svg)

## Présentation

Ce projet met en place une chaîne CI/CD avec GitHub Actions afin d'automatiser les contrôles de qualité, de sécurité et la construction de l'image Docker de l'application.

## Architecture du Pipeline

```mermaid
flowchart TD
    A[Push sur main ou Pull Request vers develop/main] --> B[GitHub Actions]
    B --> C[Quality]
    B --> D[Security]
    B --> E[Docker Build]

    C --> C1[Installation Python 3.11]
    C1 --> C2[Ruff]
    C2 --> C3[Pytest - Coverage 70%]
    C3 --> C4[Bandit]
    C4 --> C5[pip-audit]

    D --> D1[Gitleaks]
    D1 --> D2[Trivy - HIGH / CRITICAL]

    E --> E1[Checkout]
    E1 --> E2[Docker Buildx]
    E2 --> E3[Build Docker Image]

    C5 --> F[Résultats CI]
    D2 --> F
    E3 --> F
```

## Rôle des Jobs

### 1. Quality

Ce job vérifie la qualité du code Python :

- **Ruff** : analyse statique et détection des erreurs de style.
- **Pytest** : exécution des tests avec un seuil minimal de couverture de 70 %.
- **Bandit** : détection des problèmes de sécurité dans le code Python.
- **pip-audit** : vérification des vulnérabilités connues dans les dépendances Python.

### 2. Security

Ce job contrôle la sécurité du dépôt :

- **Gitleaks** : recherche des secrets et informations sensibles dans le dépôt Git.
- **Trivy** : analyse du système de fichiers pour détecter les vulnérabilités HIGH et CRITICAL.

### 3. Docker Build

Ce job construit l'image Docker de l'application :

- Checkout du dépôt.
- Configuration de Docker Buildx.
- Construction de l'image `smartstage-app:latest`.

L'image est construite sans être publiée (`push: false`).

## Déclenchement du Pipeline

Le workflow se déclenche dans les cas suivants :

- Lors d'une Pull Request vers `develop` ou `main`.
- Lors d'un push vers `main`.

## Pre-commit

Le projet utilise également **pre-commit** pour exécuter automatiquement des contrôles avant chaque commit local.

Les hooks configurés sont :

- Ruff.
- Gitleaks.

Pour installer les hooks :

```bash
pre-commit install
```

Pour exécuter les contrôles sur tous les fichiers :

```bash
pre-commit run --all-files
```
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
