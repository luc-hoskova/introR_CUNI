library(readr)
rodicky <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv")
View(Otevrena_data_NR_12_16_rodicky_cesko)

str(rodicky)

library(dplyr)
rodickySubset <- rodicky %>%
  select(rok_porodu, 
         kraj_bydliste, 
         rodinny_stav, 
         vzdelani, 
         zpusob_porodu,
         delka_hospitalizace, 
         poruchy_placentace_vcestna_placenta,
         komplikace_teh_abrupce_placenty,
         komplikace_por_ztratakrve, 
         komplikace_por_hysterektomie)
rodickySubset

#1
vcestnaPlacenta <- rodickySubset %>%
  mutate(poruchy_placentace_vcestna_placenta = as.factor(poruchy_placentace_vcestna_placenta), 
         komplikace_teh_abrupce_placenty = as.factor(komplikace_teh_abrupce_placenty), 
         komplikace_por_hysterektomie = as.factor(komplikace_por_hysterektomie), 
         komplikace_por_ztratakrve = as.factor(komplikace_por_ztratakrve), 
         rok_porodu = as.factor(rok_porodu)) %>%
  filter(poruchy_placentace_vcestna_placenta == 1, 
         komplikace_teh_abrupce_placenty == 1, 
         komplikace_por_hysterektomie == 1, 
         komplikace_por_ztratakrve == 1) %>%
  group_by(rok_porodu) %>%
  summarise(soucet = n()) 
vcestnaPlacenta

#2
levels(as.factor(rodickySubset$zpusob_porodu))

medianHospitalizace <- rodickySubset %>%
  filter(zpusob_porodu == "2") %>%
  pull(delka_hospitalizace) %>%
  median(na.rm = TRUE)
medianHospitalizace

#5 dni

#3
StavVzdelani <- rodickySubset %>%
  mutate(rodinny_stav = as.factor(rodinny_stav),
         vzdelani = as.factor(vzdelani)) %>%
  count(rodinny_stav, vzdelani)%>%
 slice_max(n)
StavVzdelani

#vdane zeny, SS s maturitou

#4
MaxPorodnost <- rodickySubset %>%
  group_by(rok_porodu) %>%
  summarise(pocet = n()) %>%
  slice_max(pocet)
MaxPorodnost

MinPorodnost <- rodickySubset %>%
  group_by(rok_porodu) %>%
  summarise(pocet = n()) %>%
  slice_min(pocet)
MinPorodnost

rozdilPorodnosti <- MaxPorodnost$pocet - MinPorodnost$pocet
rozdilPorodnosti





