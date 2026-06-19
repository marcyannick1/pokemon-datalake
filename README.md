# TP Data Lake - Pokémon

## Description

Ce projet met en place une architecture Data Lake utilisant :

- **Docker**
- **MinIO** pour le stockage objet
- **PostgreSQL** pour les métadonnées
- **n8n** pour l'orchestration des traitements

L'objectif est de stocker des données Pokémon dans un stockage objet tout en conservant leurs métadonnées dans une base relationnelle.

---

## Architecture

```
PokéAPI
   |
   v
  n8n
   |
   +--------+--------+
   |                 |
   v                 v
MinIO           PostgreSQL
```

---

## Technologies utilisées

| Technologie | Rôle |
|-------------|------|
| Docker | Conteneurisation |
| MinIO | Stockage objet compatible S3 |
| PostgreSQL | Base de métadonnées |
| n8n | Workflow d'ingestion |
| PokéAPI | Source de données |

---

## Installation

### Démarrage des services

```bash
docker compose up -d
```

Vérification :

```bash
docker ps
```

Services lancés :

- PostgreSQL
- MinIO
- n8n

### Accès aux interfaces

**MinIO**

- URL : `http://localhost:9001`
- User : `admin`
- Password : `admin123456`

**n8n**

- URL : `http://localhost:5678`

---

## Organisation du Data Lake

### Bucket

```
pokemon-datalake
```

### Structure

```
pokemon-datalake/
├── raw-pokemon/
├── pokemon-images/
├── reports/
└── errors/
```

> Les données brutes sont conservées afin de permettre de nouveaux traitements ultérieurs.

---

## Base de données

Deux tables sont utilisées :

### `pokemon_files`

Stocke les métadonnées des fichiers :

- Identifiant Pokémon
- Bucket
- Chemin objet
- Nom du fichier
- Type

### `file_ingestion_log`

Permet le suivi des traitements :

- Fichier traité
- Source
- Date
- Statut

---

## Workflow n8n

Le workflow réalise :

1. Appel de PokéAPI
2. Génération des métadonnées
3. Upload du JSON dans MinIO
4. Enregistrement dans PostgreSQL
5. Création d'un log d'ingestion

### Schéma

```
HTTP Request
     |
     v
Edit Fields
     |
 +---+---+
 |       |
 v       v
MinIO  PostgreSQL
          |
          v
       Log table
```

---

## Captures

- Docker
- MinIO
- Workflow n8n
- Table `pokemon_files`
- Table `file_ingestion_log`

---

## Exemple d'objet stocké

**Chemin :** `pokemon-datalake/raw-pokemon/25.json`

Contient les données JSON du Pokémon Pikachu.# pokemon-datalake
