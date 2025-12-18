# Projeto de Análise Estatística: Idades de Esposas e Maridos
> Trabalho realizado para a disciplina: Estatística Aplicada I, no curso de Inteligência Artifical Aplicada da UFPR

## 1. Visão Geral

O objetivo deste projeto é comparar a distribuição de idade entre cônjuges (variáveis `age` para esposas e `husage` para maridos). A análise busca identificar padrões de centralidade, dispersão, presença de valores atípicos (*outliers*) e verificar se as diferenças observadas entre os grupos são estatisticamente significativas.

## 2. Estrutura do Projeto

O projeto está dividido em três scripts principais de execução e um relatório técnico:

* **`T1.r` (Análise Exploratória Visual):** Geração de Boxplots, Histogramas e Tabelas de Frequência.


* **`T2.r` (Estatística Descritiva):** Cálculo de medidas de tendência central e variabilidade.


* **`T3.r` (Inferência Estatística):** Execução de testes de normalidade, variância e comparação de médias/medianas.


* **`Estatística.pdf`:** Documento consolidado com os gráficos gerados e a interpretação teórica dos resultados.



---

## 3. Metodologia e Resultados

### A. Gráficos e Tabelas (Item 1)

Foram utilizadas representações gráficas para entender o comportamento dos dados:

* **Boxplots:** Identificaram que as esposas possuem uma distribuição mais homogênea e sem *outliers*, enquanto os maridos apresentam uma cauda longa à direita com *outliers* acima dos 70 anos.


* **Histogramas:** Mostraram uma distribuição aproximadamente simétrica para as esposas, concentrada entre 30 e 45 anos, e uma distribuição assimétrica para os maridos.



### B. Medidas de Posição e Dispersão (Item 2)

Os cálculos numéricos confirmaram as observações visuais:

| Aspecto | Esposas (`age`) | Maridos (`husage`) |
| --- | --- | --- |
| **Média** | 39,43 anos | 42,45 anos 
| **Mediana** | 39 anos | 41 anos 
| **Moda** | 37 anos | 44 anos 
| **Desvio Padrão** | 9,99 anos | 11,23 anos 
| **Coef. de Variação** | 25,33% | 26,45% 


**Conclusão:** Os maridos tendem a ser, em média, mais velhos e possuem idades mais dispersas do que as esposas.

---

### C. Testes de Hipóteses (Item 3)

Para validar as conclusões, foram aplicados os seguintes testes:

1. **Teste F (Variância):** Confirmou que há uma diferença significativa nas variâncias das duas amostras (p < 0.05), indicando que os dados dos maridos são mais variados.


2. **Teste Z (Médias):** Utilizado para comparar as médias devido ao grande tamanho da amostra. O resultado indicou que a diferença entre as médias de idade é estatisticamente significativa (p < 0.05).


3. **Teste de Mann-Whitney (Medianas):** Este teste não paramétrico indicou que as medianas não diferem de forma tão acentuada quanto as médias (p = 0,28), sugerindo que a maior diferença reside nas extremidades das distribuições (presença de maridos muito mais velhos).



---

## 4. Requisitos e Tecnologias

Para reproduzir a análise, é necessário ter o ambiente R instalado com os seguintes pacotes:

* `BSDA`, `TigerStats`, `dplyr`, `ggpubr`, `onewaytests`, `sjPlot`.

**Comando de Carga de Dados:**

```r
load("salarios.RData")

```

## 5. Conclusão Geral

A análise demonstrou que o **modelo paramétrico (Teste Z)** é o mais apropriado para descrever esta base de dados. Embora as medianas sejam próximas, o comportamento das médias e a dispersão dos dados confirmam que os maridos nesta amostra são geralmente mais velhos que as esposas.
