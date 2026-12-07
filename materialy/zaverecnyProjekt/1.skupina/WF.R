library(readr)
Otevrena_data_NR_12_16_rodicky_cesko <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv")

#1
library(dplyr)
N1a_data_rodiček <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  filter(
    poruchy_placentace_vcestna_placenta == 1
  )
N1b_data_rodiček <- N1a_data_rodiček %>% filter( komplikace_teh_abrupce_placenty == 1 )
N1C <- N1b_data_rodiček  %>% filter(komplikace_por_ztratakrve ==1)
N1D <- N1C %>% filter(komplikace_por_hysterektomie==1)
nrow(N1D)
N1D  %>% count(rok_porodu)

#2
N2_cisar <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  filter(
    zpusob_porodu == 2
  )
median_delky_hospitelizace <- median(N2_cisar$delka_hospitalizace,  na.rm = TRUE)
paste(median_delky_hospitelizace, "dní")

#3
N3_anotovanaDataOvdelani_a_RODINNY_stav <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  mutate(
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "1", "svobodná žena"),
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "2", "vdaná žena"),
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "3", "rozvedená žena"),
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "4", "vdova"),
    vzdelani = replace(vzdelani, vzdelani == "1", "základní i neukončené"),
    vzdelani = replace(vzdelani, vzdelani == "2", "střední škola bez maturity"),
    vzdelani = replace(vzdelani, vzdelani == "3", "střední škola s maturitou"),
    vzdelani = replace(vzdelani, vzdelani == "4", "vysokoškolské vzdělání")
  )
N3_anotovanaDataOvdelani_a_RODINNY_stav %>% count(rodinny_stav)
N3_anotovanaDataOvdelani_a_RODINNY_stav %>% count(vzdelani)
pocty_N3 <-N3_anotovanaDataOvdelani_a_RODINNY_stav  %>%  count(rodinny_stav, vzdelani)
max_pocty<-pocty_N3 %>% slice_max(n, n = 1)
max_pocty

#4
ppr <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  count(rok_porodu, name = "pocet_porodu")
rnp <-ppr %>% 
  slice_max(pocet_porodu, n = 1)
rnmp <- ppr %>% 
  slice_min(pocet_porodu, n = 1)
rnp$pocet_porodu - rnmp$pocet_porodu
