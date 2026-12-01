library(ggplot2)
library(tidyverse) #ggplot je soucasti tidyverse

dataNewborns <- read.delim("newborns.txt")

str(dataNewborns)

dataNewborns <- na.omit(dataNewborns)
dataNewborns$sex.C <- as.factor(dataNewborns$sex.C)
str(dataNewborns)

#Z datasetu datanewborns zjistěte a zobrazte průměrnou váhu novorozence v závislosti na jeho pohlaví a počtu starších sourozenců.

meanWeightSexPrch <- dataNewborns %>% 
  group_by(sex.C, prch.N) %>% 
  summarise(mean_weight = mean(weight.C)); meanWeightSexPrch


ggplot(meanWeightSexPrch, aes(x = factor(prch.N), y = mean_weight, fill = sex.C)) + #musím dát počet sourozenců jako faktor
  geom_col(position = "dodge") + 
  labs(title="Průměrná váha novorozence v závislosti na počtu sourozenců
       a na pohlaví", 
       x = "Počet sourozenců",
       y = "Váha (g)",
       fill = "Pohlaví")  # datasetu se nenarodila žádná holčička, která by měla 8 sourozenců a žádný chlapeček, který má 9 sourozenců


#Máme dataset diamonds v R, která v sobě obsahuje informace o typu a hodnotě jednotlivých diamantů. Pomocí grafu ukaž, jaká je distribuce ceny (price) na základě kvality zpracování (cut).

str(diamonds)

ggplot(diamonds, aes(x = cut, fill = price)) +
  geom_bar(colour = "black") +
  labs (title = "Cena diamantu v zvislosti na jeho zpracování",
        x = "Kvalita zpracování",
        y = "Cena")
#toto nam ale neukazuje distribuci ceny
#opravdu se distribuce ceny dela barplotem? co za typ dat to je?