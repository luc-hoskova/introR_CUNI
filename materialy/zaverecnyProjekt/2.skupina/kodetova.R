library(readr)
library(dplyr)

# ahoj, nakonec jsem musela stahovat primo ze stranek komprimovany soubor, protoze kdyz jsem ho stahla z excelu, byl useknuty a hazelo mi to vysledek 7

dataNewborns <- read_csv("Otevrena-data-NR-10-13-novorozenci-cesko.csv.gz")

# 1. otazka - filter, holcicky
holcicky <- dataNewborns %>%
  filter(pohlavi == 2,
         vaginalne_spontanne == 1,
         gestacni_stari == 1,
         porodni_hmotnost == 1,
         lecba_sal_masaz == 1)
nrow(holcicky)

# 2. otazka - chlapci, steroidy intubace
chlapecci <- dataNewborns %>%
  filter(pohlavi == 1,
         lecba_sal_intubace == 1,
         lecba_odd_steroidy_BPD == 1) %>%
  mutate(porodni_hmotnost = factor(porodni_hmotnost,
                                   levels = c(1, 2, 3, 4),
                                   labels = c("< 1500 g", "1500–2499 g",
                                              "2500–3499 g", "3500 g a více")))
#zde zavolam nejcetnejsi
chlapecci %>% count(porodni_hmotnost)
chlapecci %>% count(porodni_hmotnost) %>% slice_max(n)


# 3. otazka - vrozena vada podle gestacniho veku
vada <- dataNewborns %>%
  filter(vrozena_vada == 1) %>%
  mutate(gestacni_stari = factor(gestacni_stari,
                                 levels = c(1, 2, 3, 4),
                                 labels = c("<= 31+6 t.t.",
                                            "32+0 – 36+6 t.t.",
                                            "37+0 – 38+6 t.t.",
                                            ">= 39+0 t.t.")))

vada %>% count(gestacni_stari)

# 4. otazka - vrozena vada + detsky domov
detskydomov <- dataNewborns %>%
  filter(vrozena_vada == 1,
         propusteni_duvod == 3) %>%
  mutate(pohlavi = factor(pohlavi,
                          levels = c(1, 2, 3),
                          labels = c("chlapec", "děvče", "nespecifikováno")))

detskydomov %>% count(pohlavi)