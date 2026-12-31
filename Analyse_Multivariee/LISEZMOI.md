# Analyse multivariée — Étape 3 du projet de fin de module

**Équipe : Anouar Baoutoul, Adam Talibi et Ayoub Laghzaoui** (4IIR Groupe 4, EMSI Marrakech)
Module Analyse des données — Dr Zineb Bousbaa — Chapitre 4 : Analyse multivariée

## Livrable demandé par la prof

**`Rapport_Analyse_Multivariee_Feux_Maroc.pdf`** (33 pages) : code R, résultats numériques, graphiques et interprétations.

## Fichiers du pack

| Fichier | Rôle |
|---|---|
| `Rapport_Analyse_Multivariee_Feux_Maroc.pdf` | Le rapport PDF à remettre |
| `Analyse_Multivariee_Feux_Maroc.Rmd` | Le notebook R source (à ouvrir dans RStudio, bouton **Knit**) |
| `Analyse_Multivariee_Feux_Maroc.html` | Le même rapport en page web |
| `dataset_feux_meteo_prepare.csv` | Les données — à garder dans le même dossier que le .Rmd |
| `figure/` | Les graphiques générés (PNG) |

Aucun package R à installer : AFC, ACM et ACP sont calculées en R de base (`svd`, `prcomp`, `chisq.test`).

## Contenu (consignes de la prof)

1. Variables catégorielles identifiées : `feu`, `mois`, classes température / humidité / pluie / vent (+ origine et statut en supplémentaires)
2. Tableaux de contingence avec profils en pourcentages
3. Tests du Khi-deux + V de Cramér + résidus ajustés + correction de Holm
4. AFC mois × classe de température : valeurs propres, inertie, contributions, cos², plan factoriel interprété
5. ACM sur 6 variables actives : inertie brute et corrigée de Benzécri, contributions, cos², plans modalités et individus interprétés
6. Complément ACP des variables numériques (cours Chapitre 4)
7. Conclusions liées à la problématique des feux
