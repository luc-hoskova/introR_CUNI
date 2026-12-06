# Domaci ukol, lekce 6 (Vizualizace)
# Eva Kamenna


library(tidyverse)

# colour vs fill - tečky, obrysy vypadají na colour, výplně na fill

data_newborns <- read.delim("sources/newborns.txt")

str(data_newborns)

# 1. Z datasetu dataNewborns zjistěte a zobrazte průměrnou váhu novorozence
#    v závislosti na jeho pohlaví a počtu starších sourozenců.

# skupiny: sex.C = m/f, prch.N = 0-?, weight.C = int, předpokládám v gramech
# asi boxploty se zobrazeným průměrem, sloupec pro každý počet sourozenců zvlášť oddělen mezerou, v každém takovém sloupci dva boxploty vedle sebe pro f a m (červená a modrá)
#grouped barchart https://r-graph-gallery.com/48-grouped-barplot-with-ggplot2

hmotnosti <- data_newborns %>%
  na.omit %>% 
  group_by(prch.N, sex.C) %>% 
  summarise(prumer_vaha = mean(weight.C, na.rm = TRUE))

hmotnosti

ggplot(data = hmotnosti, aes(x = as.factor(prch.N), y = prumer_vaha, fill = sex.C)) +
  geom_col(position = "dodge") + # geom_bar použiju když něco počítám z dat, geom_col když už mám hodnoty v tabulce
  labs(title = "Průměrná váha novorozenců podle počtu starších sourozenců a pohlaví", 
       x = "Počet starších sourozenců", y = "Průměrná váha", fill = "Pohlaví")+
  theme_minimal()


# Zakomentovaný violin plot - tady mi pomáhala AI, ale postupně, snažila jsem se naučit jak bych ten graf dělala
# ggplot(na.omit(data_newborns), aes(x = as.factor(prch.N), y = weight.C, fill = sex.C)) +
#   geom_violin(scale = "width", position = position_dodge(width = 0.9)) +
#   geom_point(position = position_jitterdodge(jitter.width = 0.15, dodge.width = 0.9),
#              size = 0.3, alpha = 0.1)+
#   stat_summary(fun = mean, geom = "crossbar", width = 0.5,
#                position = position_dodge(width = 0.9))

# 2. Máme dataset diamonds v R, který obsahuje informace o typu a hodnotě
#    jednotlivých diamantů. Pomocí grafu ukaž, jaká je distribuce ceny (price)
#    na základě kvality zpracování (cut).

diamonds
str(diamonds)
unique(diamonds$cut)

ggplot(diamonds, 
        aes(x = cut, y = price, fill = cut)) +
  geom_boxplot()+
  labs(title = "Cena diamantů podle kvality zpracování", 
       x = "Kvalita zpracování", y = "Cena", fill = "Kvalita")+
  theme_minimal()

# EXPERIMENT s denstity plot
# ggplot(diamonds, aes(x = price, fill = cut)) +
#   geom_density(aes(y = after_stat(count)), alpha = 0.5)+
#   # geom_density(alpha = 0.5) + scale_y_continuous(labels = scales::label_number())+
#   scale_fill_brewer(palette = "Dark2")+
#     labs(title = "Cena diamantů podle kvality zpracování", 
#        x = "Cena", y = "Četnost", fill = "Kvalita")+
#   theme_minimal()


# zajímá mě, jak je na tom cena vzhledem ke karátům
# ggplot(diamonds, aes(x=carat, y=price, alpha= cut, colour = cut)) + 
#   geom_point(size=1, alpha = 0.5) + #color="#69b3a2"
#   scale_colour_brewer(palette = "Dark2") +
#   labs(title = "Cena diamantů podle karátů", 
#        x = "Karáty", y = "Cena", colour = "Kvalita")+
#   theme_minimal()
# 
# 
# RColorBrewer::display.brewer.all()
