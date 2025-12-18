# Carregando a base de dados
load("salarios.RData")


# --------------------------------------
# (a) Boxplot e Histograma das variáveis 'age' (idade da esposa) e 'husage' (idade do marido)
# --------------------------------------

# Boxplot - Idade das Esposas
Boxplot(~age, data = salarios, id = list(method = "y"),
        ylab = "Idade das esposas", main = "Boxplot - Idade das Esposas", col = "lightblue")

# Boxplot - Idade dos Maridos
Boxplot(~husage, data = salarios, id = list(method = "y"),
        ylab = "Idade dos maridos", main = "Boxplot - Idade dos Maridos", col = "lightgreen")

# Histograma - Idade das Esposas
hist(salarios$age, main = "Histograma - Idade das Esposas",
     xlab = "Idade", col = "lightblue", breaks = 10)

# Histograma - Idade dos Maridos
hist(salarios$husage, main = "Histograma - Idade dos Maridos",
     xlab = "Idade", col = "lightgreen", breaks = 10)

# --------------------------------------
# (b) Tabela de frequências das variáveis 'age' e 'husage'
# --------------------------------------

# Frequência absoluta
tabela_age <- table(salarios$age)
tabela_husage <- table(salarios$husage)

# Exibindo as tabelas
cat("Tabela de Frequência - Idade das Esposas:\n")
print(tabela_age)

cat("\nTabela de Frequência - Idade dos Maridos:\n")
print(tabela_husage)

# Frequência relativa (opcional)
cat("\nTabela de Frequência Relativa - Idade das Esposas:\n")
print(prop.table(tabela_age))

cat("\nTabela de Frequência Relativa - Idade dos Maridos:\n")
print(prop.table(tabela_husage))
