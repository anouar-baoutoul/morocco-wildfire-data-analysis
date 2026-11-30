# Incendies de forêt au Maroc — analyse exploratoire

Analyse en R de **22 788 observations** liées aux incendies et aux conditions météorologiques au Maroc. Le dépôt rassemble les scripts, le jeu de données préparé, les graphiques, les résultats exportés et le compte rendu PDF.

## Aperçu

### Présence de feu dans le jeu de données

![Répartition des observations selon la présence de feu](Analyse_Univariee/Analyse_Univariee_RStudio/graphiques/feu.png)

### Température maximale quotidienne

![Distribution de la température maximale](Analyse_Univariee/Analyse_Univariee_RStudio/graphiques/temperature_2m_max.png)

### Température et humidité

![Relation entre température et humidité](Analyse_Bivariee/nuage_temperature_humidite.png)

Les autres graphiques et tableaux sont disponibles dans `Analyse_Univariee/Analyse_Univariee_RStudio/graphiques/` et `resultats/`.

## Contenu

| Dossier | Contenu |
|---|---|
| `Analyse_Univariee/Analyse_Univariee_RStudio/` | Analyse descriptive de 17 variables, jeu de données préparé, graphiques, tableaux CSV et compte rendu PDF |
| `Analyse_Bivariee/` | Étude de la relation entre température maximale et humidité moyenne, avec régression linéaire et corrélation de Pearson |

## Démarrer

Prérequis : **R**. Les scripts utilisent les bibliothèques de base de R, sans extension à installer.

1. Ouvrir `Analyse_Univariee/Analyse_Univariee_RStudio/Analyse_Univariee.Rproj` dans RStudio.
2. Ouvrir `analyse_univariee.R` et cliquer sur **Source**. Le script lit le CSV fourni et régénère les statistiques et graphiques.
3. Pour l’analyse bivariée, ouvrir `Analyse_Bivariee/Analyse_Bivariee.Rproj`, puis exécuter `analyse_bivariee.R`.

Les chemins de données sont relatifs au projet : aucune dépendance à un chemin propre à un ordinateur n’est nécessaire.

## Données et sources

Le jeu de données préparé contient 22 788 lignes et 17 variables, sans valeur manquante selon l’inventaire exporté. Il combine des détections de feux, des observations météorologiques et des informations géographiques. Les définitions, références et liens d’origine sont documentés dans le compte rendu et dans [`SOURCES_URL.md`](Analyse_Univariee/Analyse_Univariee_RStudio/SOURCES_URL.md).

Les sources comprennent notamment [NASA FIRMS](https://firms.modaps.eosdis.nasa.gov/country/), [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api) et [geoBoundaries](https://www.geoboundaries.org/).

## Résultats

- [Compte rendu complet (PDF)](Analyse_Univariee/Analyse_Univariee_RStudio/Compte_rendu_Analyse_univariee_RStudio.pdf)
- [Statistiques numériques](Analyse_Univariee/Analyse_Univariee_RStudio/resultats/statistiques_numeriques_R.csv)
- [Inventaire des variables](Analyse_Univariee/Analyse_Univariee_RStudio/resultats/inventaire_R.csv)
- [Graphiques univariés](Analyse_Univariee/Analyse_Univariee_RStudio/graphiques/)

Les transformations du fichier `transformations_exemples_R.csv` sont des exemples descriptifs calculés sur l’ensemble du jeu fourni. Pour une évaluation prédictive, tout paramètre de transformation doit être ajusté uniquement sur les données d’entraînement.

## Limites

Cette analyse décrit les données disponibles et ne démontre pas de lien causal. Les détections satellites ne représentent pas nécessairement tous les incendies, et les résultats dépendent de la couverture et de la préparation des données. Le rapport détaille la méthode et les sources utilisées.
