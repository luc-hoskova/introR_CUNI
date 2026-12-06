library(readr)
library(tidyverse)
rodicky <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv")
str(rodicky)


#1) Kolik rodiček, u kterých byla diagnostikována porucha vcestné placenty, utrpělo při porodu komplikaci v podobě abrupce placenty,  ztrátu krve více než 500 ml a nakonec jim byla provedena porodní hysterektomie? A v jakých letech byly tyto porody provedeny?

#vcestna placenta: 0= ne/NA, 1 = ANO
# abrupce_placenty: 0= ne/NA, 1 = ANO
# ztratakrve: 0= ne/NA, 1 = ANO
# hysterektomie: 0= ne/NA, 1 = ANO

placenta<-filter(rodicky, poruchy_placentace_vcestna_placenta == 1, komplikace_teh_abrupce_placenty  == 1, komplikace_por_ztratakrve == 1, komplikace_por_hysterektomie == 1 )

placenta_roky <-summarise(group_by(placenta, rok_porodu), pocet=n())
placenta_roky

#2) Jaký je medián kategorie všech rodiček rodících císařským řezem pro délku hospitalizace?

#1= vaginalni, 2=cisar

cisar<- filter(rodicky, zpusob_porodu == 2)

median_hospitalizace<-median(cisar$delka_hospitalizace, na.rm=TRUE)
median_hospitalizace

  
#3) Jaká je nejčastější kombinace rodinného stavu a vzdělání? Např.: nejvíce dětí se narodilo vdovám se základním vzděláním.


uloha3 <- select(rodicky, "vzdelani", "rodinny_stav", "parita")

uloha3<-uloha3 |> 
  mutate("vzdelani"=case_when(vzdelani == 1 ~ "Základní i neukončené",
                            vzdelani == 2 ~ "Střední bez maturity",
                            vzdelani == 3 ~ "Střední i s maturitou",
                            vzdelani == 4 ~ "Vysokoškolské")) |> 
  mutate("rodinny_stav"=case_when(rodinny_stav == 1 ~"Svobodná",
                                  rodinny_stav == 2 ~ "Vdaná (vč. družky)",
                                  rodinny_stav == 3 ~"Rozvedená",
                                  rodinny_stav == 4 ~"Vdova"))

uloha3<-uloha3 |> 
  group_by(vzdelani, rodinny_stav, parita) |> 
  summarise(pocet = n()) |> 
  arrange(desc(pocet))
  
uloha3 |> 
  filter(pocet==max(pocet))#staci to ?

# bez pipe

filter(uloha3, pocet==max(pocet))


#4) Jaký je rozdíl v počtu narozených dětí mezi roky s nejvyšším a nejnižším počtem porodů?
uloha4<-rodicky |> 
  group_by(rok_porodu) |> 
  summarise(pocet = n())
  
max(uloha4$pocet)-min(uloha4$pocet)




