library(tidyverse)
library(ggplot2)

# Ukol 1
datanewborns <- read.delim("newborns.txt")
str(datanewborns)
datanewborns

sum(is.na(datanewborns))
datanewborns <- na.omit(datanewborns)

datanewborns$sex.C <- as.factor(datanewborns$sex.C)
datanewborns$prch.N <- as.factor(datanewborns$prch.N)
str(datanewborns)

datanewborns2 <- datanewborns %>%
  group_by(sex.C, prch.N) %>%
  summarise(prumer = mean(weight.C))%>%
  ungroup() %>%
  mutate(sex.C = factor(sex.C, levels = c("f","m"))) %>%
  #procpak tady oprepisujes sex.C na faktor, kdyz uz ho jako faktor mas?
  complete(prch.N, sex.C, fill = list(prumer = 0))
  #nechapu moc pouziti teto funkce, a podle me zde je ten sotek co to pak rozhazi

datanewborns

ggplot(data = datanewborns,
       aes(x = prch.N, fill = factor(sex.C, levels=c("f","m")), y = prumer)) +
  geom_col(position = position_dodge(width = 0.8, preserve = "single"),
           colour = "black",
           width = 0.8
          ) +
  scale_fill_brewer(palette = "Set1", drop=FALSE) +
  geom_text(aes(label=round(prumer)),
            position = position_dodge(width=0.9, preserve = "single"),
            size=4,
            vjust = -0.3) +
  labs(title = "Váha novorozenců podle pohlaví a počtu sourozenců",
       x = "Počet sourozenců",
       y = "Průměrná váha (g)",
       fill = "Pohlaví") +
  theme_light()

# Ukol 2 - Zpusob 1
diamonds
str(diamonds)
levels(diamonds$cut)

diamonds %>% 
  mutate(cut = recode(cut,
                      "Fair" = "Dostatečná",
                      "Good"= "Dobrá",
                      "Very Good" = "Velmi dobrá",
                      "Premium" = "Výborná",
                      "Ideal" = "Dokonalá")
         ) %>%
ggplot(aes(x=price, fill=factor(cut)))+
       geom_histogram(bins = 20, color = "black") + #jak jsi prisla na 20? ;]
       facet_wrap(~ cut, scales = "free_y") +
       labs(title ="Distribuce ceny diamantů podle kvality zpracování",
            x = "Cena (USD)",
            y = "Počet diamantů",
            fill = "Kvalita zpracování") +
  theme_light()
#procpak jsi prejmenovavala jednotlive kategorie? vis co znamenaji?
#cvalim ale za praci s scale_y


# Ukol 2 - Zpusob 2
diamonds %>%
  mutate(cut = recode(cut,
                      "Fair" = "Dostatečná",
                      "Good"= "Dobrá",
                      "Very Good" = "Velmi dobrá",
                      "Premium" = "Výborná",
                      "Ideal" = "Dokonalá")
  ) %>%
  ggplot(aes(x=factor(cut), y=price, fill = factor(cut)))+
  geom_boxplot()+
  scale_fill_brewer(palette = "Spectral") +
  labs(title = "Distribuce ceny diamantů podle kvality zpracování", 
       x = "Kvalita zpracování", 
       y= "Cena (USD)",
       fill = "Kvalita zpracování")+
  theme_light()
#pozor, na toto se boxplot urcite nepouziva!!
