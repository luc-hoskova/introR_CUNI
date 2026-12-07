library(readr)
# Nacteni dat pres nespravnou funkci, data se nactou v 1 sloupci oddelene carkou, 
# na toto nacteni a dalsi zpracovani dat jsem prisla diky nesnazim pri stazeni dat
data <- read_table("Otevrena-data-NR-10-13-novorozenci-cesko.csv")
data

# Nacteni balicku pro usporadani dat, nadbytecne kroky
library(tidyr)

# Rozdeleni dat do sloupcu, nazvy sloupcu by zustaly dohromady, proto je 
# nezbytne rozdeli i sloupce
Data_rozdelena <- data %>%
  separate_wider_delim(
    cols = 1,
    delim = ",",
    names = strsplit(names(data)[1], ",")[[1]]
    )
Data_rozdelena
str(Data_rozdelena)

# Umyslne nikde nenacitam strukturu nebo hlavicku tabulky, nacteni balicku
# pro vypocty uprostred skriptu
library(tidyverse) 

# Nutnost premeny datoveho typu a odstraneni uvozovek
Data_rozdelena <- type_convert(Data_rozdelena)
names(Data_rozdelena) <- gsub('"', '', names(Data_rozdelena))
Data_rozdelena <- Data_rozdelena %>%
  mutate(across(where(is.character), ~ gsub('"', '', .x)))
Data_rozdelena

# Ukol 1
devcata <- Data_rozdelena[Data_rozdelena$pohlavi == 2,]
devcata
gest <- devcata[devcata$gestacni_stari == 1,]
gest
hmot <- gest[gest$porodni_hmotnost == 1,]
hmot
porod <- hmot[!is.na(hmot$vaginalne_spontanne)&hmot$vaginalne_spontanne == 1,]
porod
masaz <- porod[!is.na(porod$lecba_sal_masaz)&porod$lecba_sal_masaz == 1,]
masaz
nrow(masaz)

# Ukol 2
intubace <- Data_rozdelena[!is.na(Data_rozdelena$lecba_sal_intubace) & Data_rozdelena$lecba_sal_intubace == 1, ]
str(intubace)
dysplazie <- intubace[!is.na(intubace$lecba_odd_steroidy_BPD) & intubace$lecba_odd_steroidy == 1,]
dysplazie
chlapci <- dysplazie[dysplazie$pohlavi == 1, ]
chlapci
nazvy <- c(
  "1" = "Mene než 1500 g",
  "2" = "1500–2499 g",
  "3" = "2500–3499 g",
  "4" = "3500 g a více"
)
chlapci$porodni_hmotnost <- nazvy[as.character(chlapci$porodni_hmotnost)]
hmotnost <- unique(na.omit(chlapci$porodni_hmotnost))
hmotnost
maximum <- 0
kategorie <- NA
for (i in hmotnost) {
  pocet <- sum(chlapci$porodni_hmotnost == i, na.rm = TRUE)
  if(pocet > maximum) {
    maximum <- pocet
    kategorie <- i
  }}
kategorie

# Ukol 3
vada <- Data_rozdelena[!is.na(Data_rozdelena$vrozena_vada)& Data_rozdelena$vrozena_vada ==1,]
vada
nazvy_gestace <- c(
  "1" = "<= 31+6 tyden tehotenstvi",
  "2" = "32+0–36+6 tyden tehotenstvi",
  "3" = "37+0–38+6 tyden tehotenstvi",
  "4" = ">= 39+0 tyden tehotenstvi"
)
vada$gestacni_stari <- nazvy_gestace[as.character(vada$gestacni_stari)]
vektor <- vada$gestacni_stari
vektor
for (i in unique(na.omit(nazvy_gestace))) {
  pocet_gestace <- sum(vektor == i, na.rm = TRUE)
  cat(i, pocet_gestace, "\n")
}

# Ukol4
propusteni <- vada[!is.na(vada$propusteni_duvod)&vada$propusteni_duvod == 3,]
propusteni
chlapci <- sum(propusteni$pohlavi == 1)
chlapci
devcata <- sum(propusteni$pohlavi == 2)
devcata
vysledek <- ifelse(chlapci > devcata, "Chlapci", "Devcata")
vysledek

