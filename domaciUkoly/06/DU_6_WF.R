#setwd("/home/filip/Dokumenty/kurz_R_2026/6.hodina/du_6/")

library(dplyr)

# cesta k souboru newborns.txt
#dataNewborns <- read.delim("/home/filip/Dokumenty/kurz_R_2026/6.hodina/du_6/newborns.txt")


str(dataNewborns)
sum(is.na(dataNewborns))
dataNewborns <- na.omit(dataNewborns)

dataNewborns$sex.C <- as.factor(dataNewborns$sex.C)
dataNewborns$prch.N <- as.factor(dataNewborns$prch.N)

library(ggplot2)

prumer_vahy <- dataNewborns %>%
  group_by(prch.N, sex.C) %>%
  summarise(prumerna_vaha = mean(weight.C), .groups = "drop")
prumer_vahy

ggplot(data = prumer_vahy, aes(x = prch.N, y = prumerna_vaha, fill = sex.C)) +
  geom_col(position = "dodge", width = 0.5) +
  labs(
    title = "Průměrná váha",
    x = "Počet starších sourozenců",
    y = "Průměrná váha",
    fill = "Pohlaví"
  ) +
  theme_minimal()


# úkol 2

# baze R

levels(diamonds$cut)

colors <- c("red", "blue", "green", "purple", "orange")

plot(diamonds$cut,
     diamonds$price,
     col = colors, 
     xlab = "Kvalita (cut)",
     ylab = "Cena v USD (price)",
     main = "Distribuce ceny podle kvality diamantů")


# ggpplot

library(ggplot2)

ggplot(data = diamonds, aes(x = cut, y = price, fill = cut)) +
  geom_boxplot() +  scale_fill_manual(values = c("red", "blue", "green", "purple", "orange")) +  labs(
    title = "Distribuce ceny vs kvality diamantů",
    x = "Kvalita (cut)",
    y = "Cena (price)",
    fill = "Kvalita"
  ) +
  theme_minimal()
