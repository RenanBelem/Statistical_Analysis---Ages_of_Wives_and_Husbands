
load("salarios.RData")

# --------------------------------------
# (a) Média, Mediana e Moda
# --------------------------------------


media_age <- mean(salarios$age, na.rm = TRUE)
media_husage <- mean(salarios$husage, na.rm = TRUE)


mediana_age <- median(salarios$age, na.rm = TRUE)
mediana_husage <- median(salarios$husage, na.rm = TRUE)


moda_age <- as.numeric(names(which.max(table(salarios$age))))
moda_husage <- as.numeric(names(which.max(table(salarios$husage))))


cat("==== Média, Mediana e Moda ====\n")
cat("Idade das Esposas:\n")
cat("Média:", media_age, " | Mediana:", mediana_age, " | Moda:", moda_age, "\n\n")

cat("Idade dos Maridos:\n")
cat("Média:", media_husage, " | Mediana:", mediana_husage, " | Moda:", moda_husage, "\n\n")

# --------------------------------------
# (b) Variância, Desvio Padrão e Coeficiente de Variação
# --------------------------------------


variancia_age <- var(salarios$age, na.rm = TRUE)
variancia_husage <- var(salarios$husage, na.rm = TRUE)


dp_age <- sd(salarios$age, na.rm = TRUE)
dp_husage <- sd(salarios$husage, na.rm = TRUE)


cv_age <- (dp_age / media_age) * 100
cv_husage <- (dp_husage / media_husage) * 100

cat("==== Variância, Desvio Padrão e Coeficiente de Variação ====\n")
cat("Idade das Esposas:\n")
cat("Variância:", variancia_age, " | DP:", dp_age, " | CV:", round(cv_age, 2), "%\n\n")

cat("Idade dos Maridos:\n")
cat("Variância:", variancia_husage, " | DP:", dp_husage, " | CV:", round(cv_husage, 2), "%\n\n")
