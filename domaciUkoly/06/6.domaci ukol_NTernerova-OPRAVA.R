#Z datasetu datanewborns zjistěte a zobrazte průměrnou váhu novorozence v závislosti na jeho pohlaví a počtu starších sourozenců.
data1 <- read.table("newborns.txt",
                           header = TRUE,
                           sep = "\t")
str(data1)
library(dplyr) #library by melo byt nahore
data1 <- na.omit(data1)

priemerna_vaha <- data1 %>%
  group_by(sex.C, prch.N) %>%
  summarise(prumer = mean(weight.C))
priemerna_vaha

#a kdepak mame ten graf? ;]

#Máme dataset diamonds v R, která v sobě obsahuje informace o typu a hodnotě jednotlivých diamantů. Pomocí grafu ukaž, jaká je distribuce ceny (price) na základě kvality zpracování (cut).
install.packages("ggplot2")
#instalacni kod do skriptu co se posila opravdu nedoporucuji davat
#staci library
library(ggplot2)
View(diamonds)
ggplot(data = diamonds,
       aes(x = cut,
           y = price,
           fill = cut)) +
  geom_boxplot() +
  scale_fill_manual(values = c(
    "Fair" = "#B8A99A",
    "Good" = "#BFD7EA",
    "Very Good" = "#D9D9D9",
    "Premium" = "#E8C4C4",
    "Ideal" = "#F5E6A8"
  )) +
  scale_y_continuous(limits = c(0, 20000),
                     breaks = seq(0, 20000, 2500)) +
  labs(title = "Distribuce ceny",
       x = "Kvalita brusu",
       y = "Cena (USD)",
       fill = "Kvalita brusu") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45,
                                   hjust = 1))
