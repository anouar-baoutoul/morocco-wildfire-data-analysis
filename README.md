# Morocco Wildfire Data Analysis

Analyse exploratoire des feux de forêt au Maroc à partir des détections, des observations météorologiques et des informations géographiques associées.

Le dépôt suit les trois étapes du projet de fin de module : analyse univariée, analyse bivariée et analyse multivariée. Chaque étape possède son notebook R Markdown, ses données utiles et ses résultats.

## Structure du dépôt

```text
.
├── Analyse_Univariee/
│   ├── Analyse_Univariee_Feux_Maroc.Rmd
│   ├── Analyse_Univariee_Feux_Maroc.html
│   ├── dataset_feux_meteo_prepare.csv
│   ├── dataset_normalise_R.csv
│   └── figure/
├── Analyse_Bivariee/
│   ├── Analyse_Bivariee_Feux_Maroc.Rmd
│   ├── Analyse_Bivariee_Feux_Maroc.html
│   ├── Rapport_Analyse_Bivariee_Feux_Maroc.pdf
│   ├── dataset_feux_meteo_prepare.csv
│   └── figure/
└── Analyse_Multivariee/
    ├── Analyse_Multivariee_Feux_Maroc.Rmd
    ├── Analyse_Multivariee_Feux_Maroc.pdf
    ├── dataset_feux_meteo_prepare.csv
    └── figure/
```

| Étape | Dossier | Analyses principales |
|---|---|---|
| 1 | [`Analyse_Univariee/`](Analyse_Univariee/) | Description des variables, qualité des données, valeurs manquantes et atypiques, distributions, graphiques et normalisation. |
| 2 | [`Analyse_Bivariee/`](Analyse_Bivariee/) | Relations entre variables : corrélations, comparaisons de groupes, tests d’association, régression et interprétation. |
| 3 | [`Analyse_Multivariee/`](Analyse_Multivariee/) | AFC et ACM pour les variables catégorielles, ACP pour les variables numériques, inertie, contributions, cos² et plans factoriels. |

## Démarrage rapide

### Prérequis

- R et RStudio
- `rmarkdown` et `knitr` pour compiler les notebooks
- Une distribution LaTeX compatible avec XeLaTeX pour produire les rapports PDF

Les notebooks utilisent aussi certains packages d’analyse. Leurs noms et les instructions d’installation figurent au début de chaque fichier `.Rmd` ou dans le fichier `LISEZMOI.md` du dossier concerné.

### Ouvrir un livrable

1. Choisir l’un des trois dossiers d’analyse.
2. Ouvrir son fichier `.Rmd` dans RStudio.
3. Cliquer sur **Knit** et choisir le format HTML ou PDF proposé par le notebook.
4. Pour lire les résultats sans exécuter le code, consulter le HTML ou le PDF déjà fourni lorsqu’il est disponible.

Les CSV nécessaires sont fournis dans les dossiers correspondants; les notebooks peuvent être exécutés sans chemin propre à un autre ordinateur. Les fichiers et détails propres à chaque étape sont décrits dans les `LISEZMOI*.md` des dossiers.

## Données et interprétation

Le jeu préparé contient 22 788 observations et 17 variables. Il associe des observations de feu, des mesures météorologiques et des informations de position et de provenance. Les rapports décrivent les traitements et les variables utilisées.

Les résultats sont descriptifs et associatifs. Ils dépendent de la couverture des sources, de la préparation du jeu et, pour certaines méthodes, du regroupement des mesures en classes. Ils ne suffisent pas à établir une relation causale.

## Sources

- [NASA FIRMS](https://firms.modaps.eosdis.nasa.gov/country/)
- [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api)
- [geoBoundaries](https://www.geoboundaries.org/)

Les références détaillées et les choix de préparation sont documentés dans les fichiers de chaque étape.
