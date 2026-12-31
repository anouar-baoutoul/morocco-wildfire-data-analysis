# Analyse univariée — Notebook R (RStudio)

**Équipe : Anouar Baoutoul, Adam Talibi et Ayoub Laghzaoui** (4IIR Groupe 4, EMSI Marrakech)
Module Analyse des données — Dr Zineb Bousbaa — Chapitre 2 : Analyse univariée

## Fichiers

| Fichier | Rôle |
|---|---|
| `Analyse_Univariee_Feux_Maroc.Rmd` | Le notebook R (R Markdown) — le fichier à ouvrir dans RStudio |
| `Analyse_Univariee_Feux_Maroc.html` | Le notebook déjà généré, lisible dans un navigateur sans RStudio |
| `dataset_feux_meteo_prepare.csv` | Les données (22 788 observations, 17 variables) — à garder dans le même dossier |
| `dataset_normalise_R.csv` | Le jeu normalisé produit par la §5 |
| `figure/` | Les 19 graphiques générés (PNG) |

## Lancer dans RStudio (Windows)

1. Dézippe le pack, ouvre `Analyse_Univariee_Feux_Maroc.Rmd` dans RStudio.
2. Clique sur **Knit** (en haut de l'éditeur). Le HTML se régénère avec tous les tableaux et graphiques.
3. Aucun package à installer : le notebook n'utilise que R de base (+ `knitr`, inclus dans RStudio).

## Correspondance avec les questions de la prof

1. Mesures statistiques → §1 · 2. Interprétation → §2 · 3. Valeurs manquantes → §3 ·
4. Valeurs aberrantes (a/b/c) → §4 · 5. Normalisation → §5 · 6. Visualisations et fréquences → §6
