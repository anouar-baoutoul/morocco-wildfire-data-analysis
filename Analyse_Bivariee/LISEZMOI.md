# Analyse bivariée — Étape 2 du projet de fin de module

**Équipe : Anouar Baoutoul, Adam Talibi et Ayoub Laghzaoui** (4IIR Groupe 4, EMSI Marrakech)
Module Analyse des données — Dr Zineb Bousbaa — Chapitre 3 : Analyse bivariée

## Fichiers du pack

| Fichier | Rôle |
|---|---|
| `Rapport_Analyse_Bivariee_Feux_Maroc.pdf` | Le rapport PDF (16 pages) : code R, résultats, graphiques, interprétations |
| `Analyse_Bivariee_Feux_Maroc.Rmd` | Le notebook R source (RStudio, bouton **Knit**) |
| `Analyse_Bivariee_Feux_Maroc.html` | Le même rapport en page web |
| `dataset_feux_meteo_prepare.csv` | Les données — à garder dans le même dossier que le .Rmd |
| `figure/` | Les graphiques générés (PNG) |

Aucun package R à installer : R de base uniquement. Si le Knit PDF échoue à cause de MiKTeX, utiliser **Knit to HTML** puis Ctrl+P → Enregistrer au format PDF.

## Contenu

1. Numérique × numérique : corrélations Pearson/Spearman, nuages de points, régression linéaire humidité ~ température (R² = 0,30) avec diagnostics
2. Numérique × qualitative : météo selon le feu (test t de Welch, Mann-Whitney, d de Cohen), température selon le mois (ANOVA, η² = 0,51)
3. Qualitative × qualitative : contingence feu × pluie, Khi-deux, V de Cramér
4. Régressions logistiques simples du feu : odds ratios (température, humidité, vent, pluie)
5. Conclusions et limites
