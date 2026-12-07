library(readr)
library(dplyr)
data_projekt <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv") # https://www.nzip.cz/data/2591-rodicky-cesko-otevrena-data
View(data_projekt)
str(data_projekt)
#1
ukol1 <- filter(data_projekt, poruchy_placentace_vcestna_placenta == 1) 
ukol1_2 <- filter(ukol1, komplikace_teh_abrupce_placenty == 1)
ukol1_3 <- filter(ukol1_2, komplikace_por_ztratakrve == 1)
ukol1_4 <- filter(ukol1_3, komplikace_por_hysterektomie == 1); ukol1_4
ukol1_4$rok_porodu
table(ukol1_4$rok_porodu)

#2
ukol2 <- filter(data_projekt, zpusob_porodu == 2) %>%
           select(delka_hospitalizace); ukol2
str(ukol2)
medianHospitalizace <- median(ukol2$delka_hospitalizace, na.rm = TRUE); medianHospitalizace
medianPocetDni <- case_when(
  medianHospitalizace == 0 ~ "0 dni",
  medianHospitalizace == 1 ~ "1 den",
  medianHospitalizace == 2 ~ "2 dny",
  medianHospitalizace == 3 ~ "3 dny",
  medianHospitalizace == 4 ~ "4 dny",
  medianHospitalizace == 5 ~ "5 dni",
  medianHospitalizace == 6 ~ "6 dni",
  medianHospitalizace == 7 ~ "7-13 dni",
  medianHospitalizace == 8 ~ "vice nez 14 dni"); medianPocetDni

#3
ukol3 <- filter(data_projekt, rodinny_stav == 1) %>%
  select(vzdelani); ukol3
cetnostiSvobodna <- table(ukol3); cetnostiSvobodna
serazeniSvobodna <- sort(cetnostiSvobodna, decreasing = TRUE); serazeniSvobodna
names(serazeniSvobodna[1])
ukol3b <- filter(data_projekt, rodinny_stav == 2) %>%
  select(vzdelani); ukol3b
cetnostiVdana <- table(ukol3b); cetnostiVdana
serazeniVdana <- sort(cetnostiVdana, decreasing = TRUE); serazeniVdana
names(serazeniVdana[1]) 
ukol3c <- filter(data_projekt, rodinny_stav == 3) %>%
  select(vzdelani); ukol3c
cetnostiRozvedena <- table(ukol3c); cetnostiRozvedena
serazeniRozvedena <- sort(cetnostiRozvedena, decreasing = TRUE); serazeniRozvedena
names(serazeniRozvedena[1]) 
ukol3d <- filter(data_projekt, rodinny_stav == 4) %>%
  select(vzdelani); ukol3d
cetnostiVdova <- table(ukol3d); cetnostiVdova
serazeniVdova <- sort(cetnostiVdova, decreasing = TRUE); serazeniVdova
names(serazeniVdova[1])
spojCetnosti <- merge(serazeniSvobodna, serazeniVdana, by = "vzdelani", all.x = TRUE); spojCetnosti
spojCetnosti2 <- merge(spojCetnosti, serazeniRozvedena, by = "vzdelani", all.x = TRUE); spojCetnosti2
spojCetnosti3 <- merge(spojCetnosti2, serazeniVdova, by = "vzdelani", all.x = TRUE); spojCetnosti3
str(spojCetnosti3)
names(spojCetnosti3)[2] <- "svobodne"
names(spojCetnosti3)[3] <- "vdane"
names(spojCetnosti3)[4] <- "rozvedene"
names(spojCetnosti3)[5] <- "vdovy"; spojCetnosti3
spojCetnosti3 <- spojCetnosti3 %>%
  mutate(vzdelani = case_match(
    vzdelani,
    "0" ~ "nezname",
    "1"  ~ "ZS a neukoncene",
    "2" ~ "SS bez maturity",
    "3" ~ "SS s maturitou",
    "4" ~ "VS")); spojCetnosti3
str(spojCetnosti3)
maxCetnosti <- apply(spojCetnosti3[, 2:5], 2 , which.max); maxCetnosti 
vysledek <- spojCetnosti3$vzdelani[maxCetnosti]
names(vysledek) <- names(maxCetnosti)
vysledek
maxZeVsech <- names(which.max(colSums(spojCetnosti3[, 2:5])))
maxZeVsechvzdelani <- spojCetnosti3$vzdelani[which.max(spojCetnosti3[[maxZeVsech]])]; maxZeVsechvzdelani
data.frame(x = maxZeVsech, y = maxZeVsechvzdelani)

#4
ukol4 <- table(data_projekt$rok_porodu); ukol4
maxPocet <- max(ukol4); maxPocet
pokus <- names(maxPocet); pokus
RokMaxPocet <- names(ukol4)[which.max(ukol4)]; RokMaxPocet
minPocet <- min(ukol4); minPocet
RokMinPocet <- names(ukol4)[which.min(ukol4)]; RokMinPocet
rozdil <- maxPocet - minPocet; rozdil