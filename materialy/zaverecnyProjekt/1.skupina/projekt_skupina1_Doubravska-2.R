library(readr)
library(dplyr)
data_projekt <- read_csv("data projekt.csv") # https://www.nzip.cz/data/2591-rodicky-cesko-otevrena-data
View(data_projekt)
str(data_projekt)
# UKOL1: Kolik rodicek s diagnozou vcestne placenty melo pri porodu komplikaci abrupce, ztratu krve >500ml a hysterektomii?
# V kterem roce to bylo?
ukol1 <- filter(data_projekt, poruchy_placentace_vcestna_placenta == 1) 
ukol1_2 <- filter(ukol1, komplikace_teh_abrupce_placenty == 1)
ukol1_3 <- filter(ukol1_2, komplikace_por_ztratakrve == 1)
ukol1_4 <- filter(ukol1_3, komplikace_por_hysterektomie == 1); ukol1_4
ukol1_4$rok_porodu
table(ukol1_4$rok_porodu)
# nakonec je to stejne kratke jako s pipe %>% ?!


#UKOL2: Jaky je median pro delku hospitalizace v kategorii vsech rodicek rodicich cisarskym rezem?
ukol2 <- filter(data_projekt, zpusob_porodu == 2) %>%
           select(delka_hospitalizace); ukol2 # vyber porody cisarskym rezem a tj. ==2 a vyber u nich sloupec delka hospitalizace
str(ukol2)
medianHospitalizace <- median(ukol2$delka_hospitalizace, na.rm = TRUE); medianHospitalizace # median ze vsech delek a odstranit pripadne NA hodnoty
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
# huraa, tohle je lepsi, ale presto zustava otazka, jak by mohlo tolik zen po cisarskem rezu byt hospitalizovano 0 dni...

#UKOL3: Jaka je nejcastejsi kombinace rodinneho stavu a vzdelani?
ukol3 <- filter(data_projekt, rodinny_stav == 1) %>% #svobodna
  select(vzdelani); ukol3
cetnostiSvobodna <- table(ukol3); cetnostiSvobodna
serazeniSvobodna <- sort(cetnostiSvobodna, decreasing = TRUE); serazeniSvobodna
names(serazeniSvobodna[1]) #vysvetlit co je hodnota 3 tj. jakemu vzdelani odpovida
ukol3b <- filter(data_projekt, rodinny_stav == 2) %>% #vdana
  select(vzdelani); ukol3b
cetnostiVdana <- table(ukol3b); cetnostiVdana
serazeniVdana <- sort(cetnostiVdana, decreasing = TRUE); serazeniVdana
names(serazeniVdana[1]) 
ukol3c <- filter(data_projekt, rodinny_stav == 3) %>% #rozvedena
  select(vzdelani); ukol3c
cetnostiRozvedena <- table(ukol3c); cetnostiRozvedena
serazeniRozvedena <- sort(cetnostiRozvedena, decreasing = TRUE); serazeniRozvedena
names(serazeniRozvedena[1]) 
ukol3d <- filter(data_projekt, rodinny_stav == 4) %>% #vdova
  select(vzdelani); ukol3d
cetnostiVdova <- table(ukol3d); cetnostiVdova
serazeniVdova <- sort(cetnostiVdova, decreasing = TRUE); serazeniVdova
names(serazeniVdova[1])
# spoj tabulky cetnosti pro jednotlive rodinne stavy dohromady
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
#chci vybrat ten radek ve vzdelani, kde je max hodnota ze vsech cetnosti
vysledek <- spojCetnosti3$vzdelani[maxCetnosti]
names(vysledek) <- names(maxCetnosti)
vysledek #vybira maxima pro vsechny rodinne stavy, ne absolutni maximum
maxZeVsech <- names(which.max(colSums(spojCetnosti3[, 2:5])))
maxZeVsechvzdelani <- spojCetnosti3$vzdelani[which.max(spojCetnosti3[[maxZeVsech]])]; maxZeVsechvzdelani
# c(rodinny_stav = maxZeVsech, vzdelani = maxZeVsechvzdelani)
data.frame(x = maxZeVsech, y = maxZeVsechvzdelani) # je toto lepsi? slo mi o to zobrazit vysledek kompletne
# vdane se SS s maturitou


#UKOL4 Jaky je rozdil v poctu narozenych deti mezi roky s nejvyssim a 
#      nejnizsim poctem porodu?
#jaky je pocet porodu v jednotlivych letech?
ukol4 <- table(data_projekt$rok_porodu); ukol4
maxPocet <- max(ukol4); maxPocet # jaky je maximalni pocet porodu na rok?
pokus <- names(maxPocet); pokus
RokMaxPocet <- names(ukol4)[which.max(ukol4)]; RokMaxPocet # v jakem roce byl max pocet porodu?
minPocet <- min(ukol4); minPocet # jaky je minimalni pocet porodu na rok?
RokMinPocet <- names(ukol4)[which.min(ukol4)]; RokMinPocet # v jakem roce byl min pocet porodu?
rozdil <- maxPocet - minPocet; rozdil # jaky je rozdil mezi max a min?
# 41412


