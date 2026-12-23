# Alimentation d'un Data Warehouse avec SSIS

> Entrepôt de données d'une clinique vétérinaire sous SQL Server, alimenté par des packages SSIS (dimensions temps, localisation, animal, article et table de faits).

**BUT Science des Données – IUT de Lille (Roubaix)** · BUT 2 · S3 · 2025  
**Équipe :** Projet individuel  
**Stack :** `SQL Server` · `SSIS` · `Visual Studio` · `T-SQL` · `Modélisation en étoile`

## Contexte
Étude de cas : un chef de clinique veut analyser le CA (traitements, médicaments), les visites, les clients et les animaux par période, zone géographique, type et race d'animal.

## Ce que j'ai réalisé
- Modèle en étoile conçu à partir des besoins d'analyse (trimestre, semestre, année, ville, département, type et race).
- Script de création de l'entrepôt DW_CLINIQUE sous SQL Server.
- Un package SSIS par dimension (Temps, Localisation, Animal, Article) et un package pour la table de faits.
- Projet Visual Studio Integration Services déployable (.ispac).

## En chiffres
| packages SSIS | dimensions | table de faits |
|---|---|---|
| **5** | **4** | **1** |

## Contenu du dépôt
```
alimentation_dim_article.dtsx
alimentation_dim_localisation_temps.dtsx
creation_clinique.sql
modèle_etoile_clinique.excalidraw
Projet_Alimentation_DW_Clinique_Yass/
  alimentation_clinique_yassine/
    alimentation_clinique_yassine.database
    alimentation_clinique_yassine.dtproj
    alimentation_Dim_animal.dtsx
    alimentation_Dim_Localisation.dtsx
    alimentation_Dim_Temps.dtsx
    alimentation_Fait_Animal.dtsx
    bin/
      Development/
        alimentation_clinique_yassine.ispac
    Project.params
  Projet_Alimentation_DW_Clinique_Yass.sln
Rendu_clinique_Taha_Yassine_TOURBI.docx
```

---
Taha Yassine TOURBI · [Portfolio](https://tourbiriad26-hub.github.io) · [Tous mes projets](https://github.com/tourbiriad26-hub)
