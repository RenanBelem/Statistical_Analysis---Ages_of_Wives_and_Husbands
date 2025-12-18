
install.packages("BSDA")
install.packages("onewaytests")
install.packages("sjPlot")
install.packages("tigerstats")
install.packages("misty")
library(TigerStats)
library(BSDA)

# Carregando pacotes

options(scipen = 999)

load("C:\\Users\\anava\\OneDrive\\Documentos\\MBA\\IAA-04\\Bases de Dados Usadas nas Aulas Práticas\\salarios.RData")
View(salarios)

da <- salarios$age
dh <- salarios$husage
# Teste  paramétrico unpair 


shapiro.test(sample(da,5000))
shapiro.test(sample(dh,5000))

res.ftest <- var.test(da, dh)
print(res.ftest)

head_qf <- qf(0.95, 119, 119)
tail_qf <- 1/head_qf
mediaA <- mean(da)
mediaH <- mean(dh)

df1 <- length(da) - 1
df2 <- length(dh) - 1

head_qf <- qf(0.95, df1 = df1, df2 = df2)

df_head <- df(head_qf, df1 = df1, df2 = df2)

x <- seq(0, 5, length.out = 200)


zr <- z.test(x=da, y=dh, mu=0, sigma.x=15.17,  sigma.y=15.18,alternative = "two.sided")
print(zr)


print(qnorm(0.975))
print(qnorm(0.025))

wilcox.test(da, dh)

#pnormGC(c(-1.96, 1.96), region = "outside", mean = 0, sd = 1, graph = TRUE)

curve(dnorm(x, mean = 0, sd = 1), from = -4, to = 4, 
      col = "blue", lwd = 2, ylab = "Densidade", 
      main = "Distribuição Normal Padrão (Z)")

abline(v = -1.96, col = "red", lwd = 2, lty = 2)
abline(v = 1.96, col = "red", lwd = 2, lty = 2)

text(-1.96, 0.05, "-1.96", pos = 2, col = "red")
text(1.96, 0.05, "1.96", pos = 4, col = "red")

####################### nao parametrico
install.packages("ggpubr")
install.packages("utf8")
install.packages("labeling")
library("dplyr")
library("ggpubr")


age <- data.frame( 
  group = rep(c("Woman", "Man"),  length(da)),
  age = c(da,  dh)
)

group_by(age, group) %>%
  summarise(
    count = n(),
    median = median(age, na.rm = TRUE),
    IQR = IQR(age, na.rm = TRUE)
  )

ggboxplot(age, x = "group", y = "age", 
          color = "group", palette=c("#00AFBB", "#E7B800"),
          ylab = "age", xlab = "Groups")


res <- wilcox.test(age ~ group, data = age,
exact = FALSE, conf.int=TRUE)



wilcox.test(age ~ group, data = age, 
            exact = FALSE, alternative = "less", 
            conf.int=TRUE)

wilcox.test(age ~ group, data = age,
            exact = FALSE, alternative = "greater", 
            conf.int=TRUE)


