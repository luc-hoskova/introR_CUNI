library(readr)
DataNovorozenci <- read_csv("Otevrena-data-NR-10-13-novorozenci-cesko.csv")

View(DataNovorozenci)

str(DataNovorozenci)

library(dplyr)

PocetDievcat <- DataNovorozenci %>%
  filter(
    pohlavi == 2,
    zpusob_porodu == 1,
    vaginalne_spontanne == 1,
    gestacni_stari == 1,
    porodni_hmotnost == 1,
    lecba_sal_masaz == 1
  ) %>%
  nrow()

PocetDievcat

#alebo

PocetDievcat <- DataNovorozenci %>%
  filter(
    pohlavi == 2,
    zpusob_porodu == 1,
    vaginalne_spontanne == 1,
    gestacni_stari == 1,
    porodni_hmotnost == 1,
    lecba_sal_masaz == 1)

View (PocetDievcat)
nrow (PocetDievcat)





