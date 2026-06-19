# Partie D — Réponse rédigée

L'architecture réalisée correspond davantage à une approche **Data Lake** ou **Lakehouse** qu'à une simple base relationnelle.

**MinIO** apporte une couche de stockage objet permettant de conserver les données brutes sous différents formats (JSON, images, rapports). La conservation des données originales est importante : elle permet de rejouer des traitements, d'effectuer de nouvelles analyses ou de corriger des erreurs sans avoir à récupérer à nouveau les données depuis la source.

**PostgreSQL** ne stocke pas directement les fichiers, mais uniquement leurs métadonnées : emplacement, nom, type et informations de suivi. Cette séparation entre stockage et métadonnées améliore la flexibilité et évite de surcharger la base relationnelle avec des fichiers volumineux.

**n8n** permet d'automatiser le processus d'ingestion et de garantir la traçabilité des traitements.

Cette architecture est donc plus évolutive qu'une base relationnelle classique, car elle peut gérer différents types de données tout en conservant une organisation claire.