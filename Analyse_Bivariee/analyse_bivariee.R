# Charger les données préparées du dépôt (chemin relatif au projet RStudio)
donnees <- read.csv(
  "../Analyse_Univariee/Analyse_Univariee_RStudio/dataset_feux_meteo_prepare.csv",
  header = TRUE,
  fileEncoding = "UTF-8-BOM",
  check.names = FALSE
)

# Garder les observations complètes pour les deux variables
analyse <- donnees[
  complete.cases(donnees$temperature_2m_max, donnees$humidite_moy),
  c("temperature_2m_max", "humidite_moy")
]

# Effectif et statistiques descriptives
nrow(analyse)
summary(analyse)

# Régression linéaire
modele <- lm(humidite_moy ~ temperature_2m_max, data = analyse)

# Nuage de points et droite de régression, enregistrés en PNG
png("nuage_temp_humidite.png", width = 1200, height = 800)
plot(
  analyse$temperature_2m_max,
  analyse$humidite_moy,
  xlab = "Température maximale (°C)",
  ylab = "Humidité moyenne (%)",
  main = "Température et humidité",
  pch = 19,
  col = "darkgreen"
)
abline(modele, col = "red", lwd = 2)
dev.off()

# Corrélation de Pearson
cor.test(
  analyse$temperature_2m_max,
  analyse$humidite_moy,
  method = "pearson"
)

# Résumé de la régression
summary(modele)
