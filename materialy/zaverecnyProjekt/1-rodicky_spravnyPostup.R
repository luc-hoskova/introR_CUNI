library(tidyverse)
data <- read.csv("Otevrena-data-NR-12-16-rodicky-cesko.csv")
str(data)
data[] <- lapply(data, as.factor)
str(data)

sort(data$rodinny_stav, decreasing = TRUE)

#1
data %>%
  filter(poruchy_placentace_vcestna_placenta == 1,
         komplikace_por_hysterektomie == 1,
         komplikace_por_ztratakrve == 1,
         komplikace_teh_abrupce_placenty == 1) %>%
  count(rok_porodu)

#2
hosp <- data %>%
  filter(zpusob_porodu == 2,
         !is.na(delka_hospitalizace)) %>%
  pull(delka_hospitalizace) %>%
  median(); hosp

#3
data %>%
  filter(vzdelani != 0,
         rodinny_stav %in% 1:4) %>%
  count(vzdelani, rodinny_stav) %>%
  slice_max(order_by = n) #vz 3 rs2

#4
data %>%
  count(rok_porodu) %>%
  summarise(rozdil = max(n) - min(n)) #41412
