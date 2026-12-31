<div align="center">

# 🔥 Morocco Wildfire Data Analysis

### Comprendre les feux de forêt au Maroc grâce aux données

**R · statistiques · météo · analyse de données**

[![GitHub stars](https://img.shields.io/github/stars/anouar-baoutoul/morocco-wildfire-data-analysis?style=for-the-badge&logo=github&color=yellow)](https://github.com/anouar-baoutoul/morocco-wildfire-data-analysis/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/anouar-baoutoul/morocco-wildfire-data-analysis?style=for-the-badge&logo=github)](https://github.com/anouar-baoutoul/morocco-wildfire-data-analysis/network/members)
[![R](https://img.shields.io/badge/R-analysis-276DC3?style=for-the-badge&logo=r&logoColor=white)](https://www.r-project.org/)
[![Observations](https://img.shields.io/badge/observations-22%20788-2E8B57?style=for-the-badge)](#données)

[Explorer les analyses](#-les-trois-analyses) · [Voir les résultats](#-aperçu-des-résultats) · [Reproduire](#-démarrage-rapide)

</div>

---

## Le projet

Ce dépôt étudie les observations de feux au Maroc et leur contexte météorologique et géographique. Il rassemble **22 788 observations** et **17 variables**, puis avance en trois étapes : décrire les données, étudier les relations entre variables et résumer les profils multivariés.

L’objectif est de rendre chaque étape **lisible, vérifiable et reproductible** : le code source R Markdown, les données utilisées et les principaux résultats sont regroupés dans le dossier de chaque analyse.

## 🔎 Aperçu des résultats

<div align="center">

| Répartition spatiale | Évolution temporelle |
|:---:|:---:|
| ![Observations de feux et contour géographique du Maroc](Analyse_Univariee/figure/nuage-spatial-1.png) | ![Effectifs annuels et mensuels de 2018 à 2025](Analyse_Univariee/figure/courbes-temporelles-1.png) |
| Localisation des observations | Activité observée selon la période |

</div>

<div align="center">

| Relations météo | Analyse factorielle |
|:---:|:---:|
| ![Relations entre température, humidité, précipitations et vent](Analyse_Bivariee/figure/nuages-1.png) | ![Carte factorielle de l’AFC entre mois et classes de température](Analyse_Multivariee/figure/afc-graphique-1.png) |
| Température, humidité, précipitations et vent | Mois et classes de température |

</div>

> Les graphiques sont générés par les notebooks R Markdown et sont disponibles en meilleure résolution dans les dossiers `figure/`.

## 🧭 Les trois analyses

<table>
<tr>
<td width="33%" valign="top">

### 01 · Univariée

**Que contient le jeu de données ?**

Distributions, statistiques descriptives, qualité des données, valeurs atypiques, visualisations et normalisation.

**À ouvrir**

- [Notebook R Markdown](Analyse_Univariee/Analyse_Univariee_Feux_Maroc.Rmd)
- [Version HTML](Analyse_Univariee/Analyse_Univariee_Feux_Maroc.html)
- [Guide de l’analyse](Analyse_Univariee/LISEZMOI_R.md)

</td>
<td width="33%" valign="top">

### 02 · Bivariée

**Comment deux variables évoluent-elles ensemble ?**

Corrélations, comparaisons entre groupes, tests d’association, régression et interprétation des relations observées.

**À ouvrir**

- [Notebook R Markdown](Analyse_Bivariee/Analyse_Bivariee_Feux_Maroc.Rmd)
- [Rapport PDF](Analyse_Bivariee/Rapport_Analyse_Bivariee_Feux_Maroc.pdf)
- [Guide de l’analyse](Analyse_Bivariee/LISEZMOI.md)

</td>
<td width="33%" valign="top">

### 03 · Multivariée

**Quels profils apparaissent quand on étudie plusieurs variables ?**

AFC et ACM pour les variables qualitatives, ACP pour les variables numériques, avec plans factoriels et indicateurs d’interprétation.

**À ouvrir**

- [Notebook R Markdown](Analyse_Multivariee/Analyse_Multivariee_Feux_Maroc.Rmd)
- [Rapport PDF](Analyse_Multivariee/Analyse_Multivariee_Feux_Maroc.pdf)
- [Guide de l’analyse](Analyse_Multivariee/LISEZMOI.md)

</td>
</tr>
</table>

## 🛠️ Démarrage rapide

### Prérequis

- [R](https://cran.r-project.org/) et [RStudio](https://posit.co/download/rstudio-desktop/)
- Les packages requis par le notebook choisi, indiqués au début du fichier `.Rmd` ou dans son guide
- XeLaTeX si vous souhaitez reconstruire un rapport PDF

### Exécuter une analyse

1. Clonez le dépôt et ouvrez le dossier de l’analyse choisie.
2. Ouvrez son fichier `.Rmd` dans RStudio.
3. Cliquez sur **Knit** pour générer le rapport dans un format proposé par le notebook.
4. Pour consulter les résultats sans installer R, ouvrez les fichiers HTML ou PDF déjà présents.

Les fichiers CSV nécessaires sont fournis dans les dossiers d’analyse. Conservez le notebook et son CSV ensemble pour l’exécution.

## 📁 Structure

```text
.
├── Analyse_Univariee/       # Distributions, qualité, graphiques et préparation
├── Analyse_Bivariee/        # Relations entre deux variables et tests associés
├── Analyse_Multivariee/     # AFC, ACM, ACP et plans factoriels
├── .gitignore
└── README.md
```

## Données

Le jeu préparé rassemble des indicateurs de présence de feu, des mesures météorologiques et des coordonnées géographiques. Les sources comprennent notamment :

- [NASA FIRMS — détections satellites](https://firms.modaps.eosdis.nasa.gov/country/)
- [Open-Meteo — Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api)
- [geoBoundaries — limites administratives](https://www.geoboundaries.org/)

Les sources précises et les traitements sont documentés dans les guides et notebooks de chaque étape.

## Interprétation et limites

Les résultats décrivent les observations présentes dans le jeu préparé. La couverture des détections, l’appariement météorologique et le regroupement de certaines mesures en classes influencent les analyses. Une association statistique ou une proximité sur un plan factoriel ne démontre pas une causalité.

---

<div align="center">

**Projet académique · Analyse des données · EMSI Marrakech**

Si ce travail vous est utile, vous pouvez ⭐ le dépôt ou ouvrir une issue pour proposer une amélioration.

</div>
