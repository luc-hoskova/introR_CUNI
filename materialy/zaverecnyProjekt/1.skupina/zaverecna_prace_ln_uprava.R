library(readr)
data <- read_csv("C:/Users/Lenovo/Desktop/R_kurz/zaverecna_prace/data.csv")
str(data)
head(data)
#ukol1
#Kolik rodiček, u kterých byla diagnostikována porucha vcestné placenty, utrpělo při porodu komplikaci v podobě abrupce placenty,  ztrátu krve více než 500 ml a nakonec jim byla provedena porodní hysterektomie? 
#A v jakých letech byly tyto porody provedeny?
library(tidyverse)
str(data$poruchy_placentace_vcestna_placenta)
str(data$komplikace_teh_abrupce_placenty)
data1<-data %>%
  filter(poruchy_placentace_vcestna_placenta ==1 & poruchy_placentace_vcestna_placenta !=0) %>%
  filter(komplikace_teh_abrupce_placenty ==1 & komplikace_teh_abrupce_placenty<3) |>
  filter(komplikace_por_ztratakrve == 1) %>%
  filter(komplikace_por_hysterektomie == 1) |>
  select (rok_porodu)
data1
vysledek1 <-data1 %>%
  count(rok_porodu, name = "pocet_porodu rodiček, u kterých byla diagnostikována porucha vcestné placenty, utrpělo při porodu komplikaci v podobě abrupce placenty,  ztrátu krve více než 500 ml a nakonec jim byla provedena porodní hysterektomie") %>%
  arrange(rok_porodu); vysledek1

#ukol2
#Jaký je medián kategorie všech rodiček rodících císařským řezem pro délku hospitalizace?
str(data$zpusob_porodu)
#kodovani zpusobu porodu:
#1) Vaginální porod 2) Císařskýřez
data$zpusob_porodu <- as.character(data$zpusob_porodu)
data$zpusob_porodu <- as.factor(data$zpusob_porodu)
str(data$zpusob_porodu)
data4<-data3<-data2<-data %>%
  filter(zpusob_porodu ==2 & zpusob_porodu !=1) %>%
  select (delka_hospitalizace)
str(data4)
head(data4)
vysledek2<-paste("pocet dni je",c((median(data4$delka_hospitalizace, na.rm = TRUE))), collapse = ""); vysledek2

#ukol 3
#Jaká je nejčastější kombinace rodinného stavu a vzdělání? Např.: nejvíce dětí se narodilo vdovám se základním vzděláním.
str(data$vzdelani)
#kodovani vzdelani:
#1) Základní i neukončené 2)Střední bez maturity 3)Střední i s maturitou 4)Vysokoškolské
data$vzdelani <- as.factor(data$vzdelani)
levels(data$vzdelani)

str(data$rodinny_stav)
#kodovani rodinny stav:
#1) Svobodná 2) Vdaná (vč.družky) 3) Rozvedená 4)Vdova
data$rodinny_stav <- as.factor(data$rodinny_stav)
varianty <-
  data %>%
  filter((rodinny_stav!=0), (vzdelani != 0)) %>%
  count(rodinny_stav, vzdelani) %>%
  mutate(zastoupeni = n / sum(n) * 100)
  print(varianty, n=21)
select(filter(varianty,zastoupeni==max(zastoupeni)),rodinny_stav,vzdelani)->vysledek3;vysledek3
paste("Nejvíce dětí se narodilo ženám s kombinací vzdělání a rodinného stavu:",
      ifelse(as.character(vysledek3$vzdelani)=="1","základní vzdělání",
      ifelse(as.character(vysledek3$vzdelani)=="2","střední vzdělání bez maturity",
      ifelse(as.character(vysledek3$vzdelani)=="3","střední vzdělání s maturitou",
      ifelse(as.character(vysledek3$vzdelani)=="4","vysokoškolské vzdělání",NA)))),
      "a",
      ifelse(as.character(vysledek3$rodinny_stav)=="1","svobodná",
      ifelse(as.character(vysledek3$rodinny_stav)=="2","vdaná (vč.družky)",
      ifelse(as.character(vysledek3$rodinny_stav)=="3","rozvedená",
      ifelse(as.character(vysledek3$rodinny_stav)=="4","vdova",NA)))))
#ukol4
#Jaký je rozdíl v počtu narozených dětí mezi roky s nejvyšším
#a nejnižším počtem porodů?
data5<-
  group_by(data,rok_porodu) %>%
  count()
print(data5, n=30)
data6<-data5[data5$rok_porodu >= 2000 & data5$rok_porodu <= 2025, ]
median(data5$n)
max(data6$n)
min(data6$n)
vysledek4<-
  max(data6$n)-min(data6$n)
vysledek4
identical(data5, data6)
paste("Rozdíl je","",vysledek4,".")

