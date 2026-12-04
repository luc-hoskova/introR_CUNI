library(tidyverse)

#1 Z datasetu datanewborns zjistěte a zobrazte 
#průměrnou váhu novorozence v závislosti na jeho
#pohlaví a počtu starších sourozenců.

novorodenci <- read_delim("newborns.txt")
str(novorodenci)
sum(is.na(novorodenci))
novorodenci <- na.omit(novorodenci)
sum(is.na(novorodenci))

novorodenci$sex.C <- as.factor(novorodenci$sex.C)
novorodenci$prch.N <- as.factor(novorodenci$prch.N)

str(novorodenci)

novorodenci2 <- novorodenci %>%
  group_by(sex.C, prch.N) %>%
  summarize(priemernaVaha = mean(weight.C))

head(novorodenci2)

ggplot(data = novorodenci2, 
       aes(x = prch.N, y = priemernaVaha, fill = sex.C)) +
  geom_col(position = "dodge",
           colour = "black",
           width = 0.7) +
  scale_fill_manual(values = c("f" = "darkred", "m" = "grey"),
                    labels = c("žena", "muž")) +
  labs(title = "Priemerná váha novorodencov",
       x = "Počet starších súrodencov",
       y = "Priemerná váha (g)",
       fill = "Pohlavie") +
  theme_minimal()  

#2 Máme dataset diamonds v R, která v sobě obsahuje informace 
#o typu a hodnotě jednotlivých diamantů. Pomocí grafu ukaž, 
#jaká je distribuce ceny (price) na základě kvality zpracování (cut).

str(diamonds)
head(diamonds)

ggplot(data = diamonds,
       aes(x = cut, y = price)) +
  geom_boxplot(fill = "purple",
               colour = "black") +
  labs(title = "Cena diamantov podľa kvality",
       x = "Kvalita diamantov",
       y = "Cena diamantu") +
  theme_minimal()  