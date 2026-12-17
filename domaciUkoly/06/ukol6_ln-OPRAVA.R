#ukol1
#Z datasetu datanewborns zjistěte a zobrazte průměrnou váhu novorozence
#v závislosti na jeho pohlaví a počtu starších sourozenců.

data<-read.delim("06/newborns.txt", stringsAsFactors = TRUE)
str(data)
library(ggplot2)
library(tidyverse)
#doporucuji libraries davat na zacatek skriptu

# 1. Výpočet průměrné váhy 
vysledky <- data %>%
  filter(!is.na(prch.N) & !is.na(weight.C)) %>% #nebylo by lepsi se NA zbavit rovnou na zacatku?
  group_by(sex.C, prch.N) %>%
  summarise(
    prum_vaha = mean(weight.C),
            .groups = "drop") #zrusi seskupeni podle pohlavi
vysledky$prch.N <-as.factor(vysledky$prch.N) #a co si faktorovat uz na zacatku?

head(vysledky)
str(vysledky)

#2. zobrazeni
ggplot(data = vysledky, aes(x = prch.N, 
                            y = prum_vaha, 
                            fill = sex.C)) +
  geom_col(
      width = 0.7,
      position = position_dodge(
      width = 0.9,
      preserve = "single"),
      alpha = 0.85) +
  #preserve single necha vsechny sloupce stejne siroke
  #position_dodge2 vycentruje sloupec, width urcuje sirky a mezery
  
  #nazvy os a nazev grafu
  labs(
    title = "Prumerna vaha novorozencu podle pohlavi a poctu sourozencu",
    x = "pocet sourozencu",
    y = "prumerna vaha novorozence (g)",
    fill = "pohlavi"
  ) +
  #styl
  scale_fill_manual(
    values = c("salmon", "darkblue"), 
    labels = c("XX", "XY") #s timto opatrne - mame nekde definici
  ) +
  theme_minimal() +

  # popisky
  geom_text(
    aes(label = round(prum_vaha, 0)), #zaokrouhleni
    position = position_dodge(width = 0.9, preserve = "single"),
    angle = 45, #otoceni popisku o uhel 45
    vjust = -2,# posun popisku nad sloupec
    hjust = 0.1, # odsazeni
    size = 2) 
#vlastne s tim porad nejsem spokojena, chtela bych vic mista nad sloupci pro popisky, jak to udelat?
#zmenila jsem vjust - je toto, ci mela na mysli?
    
#ukol2
#Máme dataset diamonds v R, která v sobě obsahuje informace 
#o typu a hodnotě jednotlivých diamantů. 
#Pomocí grafu ukaž, jaká je distribuce ceny (price) 
#na základě kvality zpracování (cut).
head(diamonds)
str(diamonds$price)
str(diamonds$cut)
ggplot(
  data = diamonds,aes(x = price, fill =cut)) +
    geom_histogram(
      bins = nclass.Sturges(diamonds$price),
      position = "stack",
      color = "lightgreen") +
  facet_wrap(~ cut, scales ="free") + #rozdelim podle kvality, aby se histogramy neprekryvaly
  #kazdy bude mit svoje rozmezi hodnot, aby to vypadalo lepe
  labs(
    title = "Distribuce ceny diamantu podle jejich kvality",
    x = "cena",
    y = "pocet diamantu",
    fill = "kvalita") +
  theme(
    axis.text = element_text(size = 5) #zmensim pismo na osach
  )
#velka pochvala, jsi prvni kdo mi to odevzdal spravne s histogramem :]
#chvalim i rozdeleni do jednotlivych grafu

#navrh na zamysleni, nikoliv oprava:
#neslo by si ty grafy seradit nejak pod sebe, aby to byl ve vysledku mensi obrazek?
#ty vysoke y osy nam do toho trochu hazi vidle.... ale. Musi to byt na ose y? ;]
  
  
    
