library(readr)
library(tidyverse)
library(ggplot2)
newborns<-read.delim("newborns.txt")
newborns<-na.omit(newborns)


View(newborns)

#1 Z datasetu datanewborns zjistěte a zobrazte průměrnou váhu novorozence v závislosti na jeho pohlaví a počtu starších sourozenců.

newborns$prch.N <- as.factor(newborns$prch.N)
newborns$sex.C <- as.factor(newborns$sex.C)

ggplot(data = newborns,
       aes(x = prch.N,
           y = weight.C,
           fill = sex.C)) +
  geom_bar(stat = "summary",
           fun = "mean",
           position = "dodge",
           color = "black") +
  geom_text(stat = "summary",
            fun = "mean",
            aes(label = round(after_stat(y), 1)),
            position = position_dodge(width = 1),
            vjust = -0.5,
            size = 3) +
  labs(
    title = "Průměrná hmotnost novorozenců podle počtu sourozenců a pohlaví",
    x = "Počet sourozenců",
    y = "Průměrná hmotnost",
  )




#2Máme dataset diamonds v R, která v sobě obsahuje informace o typu a hodnotě jednotlivých diamantů. Pomocí grafu ukaž, jaká je distribuce ceny (price) na základě kvality zpracování (cut).

data("diamonds")

barplot(tapply(diamonds$price, diamonds$cut, mean), 
        ylim = c(0, 5000),
        xlab = "Kvalita",
        ylab = "Cena",
        main = "Distribuce ceny na základě kvality",
        col = "limegreen")






