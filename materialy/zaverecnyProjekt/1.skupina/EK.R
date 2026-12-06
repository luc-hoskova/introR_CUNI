library(tidyverse)
rodicky_source <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv/Otevrena-data-NR-12-16-rodicky-cesko.csv")
str(rodicky_source)
head(rodicky_source)
glimpse(rodicky_source)

table(rodicky_source$vek_matky, useNA = "ifany")

#1
krvava_abrupce <- rodicky_source %>% 
  filter(poruchy_placentace_vcestna_placenta == 1) %>% 
  filter(komplikace_teh_abrupce_placenty == 1) %>% 
  filter(komplikace_por_ztratakrve == 1) %>% 
  group_by(komplikace_por_hysterektomie) 
krvava_abrupce

pocet_abrupci <- krvava_abrupce %>%
  summarise(pocet = n())
  
I_s_hysterektomie <- krvava_abrupce[krvava_abrupce$komplikace_por_hysterektomie == 1, ]
roky_hysterektomie <- table(I_s_hysterektomie$rok_porodu)
roky_hysterektomie

#2
cis_rez <- rodicky_source %>% 
  filter(zpusob_porodu == 2) %>% 
  pull(delka_hospitalizace) %>% 
  median(na.rm = TRUE)
cis_rez

preklad_dnu <- case_when(
  is.na(cis_rez) ~ "někde tam máš chybu",
  cis_rez == 0 ~ "0 dnů.", 
  cis_rez == 1 ~ "1 den.", 
  cis_rez == 2 ~ "2 dny.", 
  cis_rez == 3 ~ "3 dny.", 
  cis_rez == 4 ~ "4 dny.", 
  cis_rez == 5 ~ "5 dní.", 
  cis_rez == 6 ~ "6 dní.", 
  cis_rez == 7 ~ "7-13 dní", 
  cis_rez == 8 ~ "Více než 14 dní.")

preklad_dnu

#3
svob_zakl <- rodicky_source %>% 
  filter(rodinny_stav == 1) %>% 
  filter(vzdelani == 1) %>% 
  nrow()

svob_strbm <- rodicky_source %>% 
  filter(rodinny_stav == 1) %>% 
  filter(vzdelani == 2) %>% 
  nrow()

svob_strsm <- rodicky_source %>% 
  filter(rodinny_stav == 1) %>% 
  filter(vzdelani == 3) %>% 
  nrow()

svob_vys <- rodicky_source %>% 
  filter(rodinny_stav == 1) %>% 
  filter(vzdelani == 4) %>% 
  nrow()
svob_zakl

vda_zakl <- rodicky_source %>% 
  filter(rodinny_stav == 2) %>% 
  filter(vzdelani == 1) %>% 
  nrow()

vda_strbm <- rodicky_source %>% 
  filter(rodinny_stav == 2) %>% 
  filter(vzdelani == 2) %>% 
  nrow()

vda_strsm <- rodicky_source %>% 
  filter(rodinny_stav == 2) %>% 
  filter(vzdelani == 3) %>% 
  nrow()

vda_vys <- rodicky_source %>% 
  filter(rodinny_stav == 2) %>% 
  filter(vzdelani == 4) %>% 
  nrow()

rozv_zakl <- rodicky_source %>% 
  filter(rodinny_stav == 3) %>% 
  filter(vzdelani == 1) %>% 
  nrow()

rozv_strbm <- rodicky_source %>% 
  filter(rodinny_stav == 3) %>% 
  filter(vzdelani == 2) %>% 
  nrow()

rozv_strsm <- rodicky_source %>% 
  filter(rodinny_stav == 3) %>% 
  filter(vzdelani == 3) %>% 
  nrow()

rozv_vys <- rodicky_source %>% 
  filter(rodinny_stav == 3) %>% 
  filter(vzdelani == 4) %>% 
  nrow()

vdov_zakl <- rodicky_source %>% 
  filter(rodinny_stav == 4) %>% 
  filter(vzdelani == 1) %>% 
  nrow()

vdov_strbm <- rodicky_source %>% 
  filter(rodinny_stav == 4) %>% 
  filter(vzdelani == 2) %>% 
  nrow()

vdov_strsm <- rodicky_source %>% 
  filter(rodinny_stav == 4) %>% 
  filter(vzdelani == 3) %>% 
  nrow()

vdov_vys <- rodicky_source %>% 
  filter(rodinny_stav == 4) %>% 
  filter(vzdelani == 4) %>% 
  nrow()

rodin_vzdel <- c("Svobodné se základním vzděláním" = svob_zakl, 
                 "Svobodné se středním vzděláním bez maturity" = svob_strbm,
                 "Svobodné se středním vzděláním s maturitou" = svob_strsm,
                 "Svobodné s vysokoškolským vzděláním" = svob_vys,
                 "Vdané se základním vzděláním" = vda_zakl, 
                 "Vdané se středním vzděláním bez maturity" = vda_strbm,
                 "Vdané se středním vzděláním s maturitou" = vda_strsm,
                 "Vdané s vysokoškolským vzděláním" = vda_vys,
                 "Rozvedené se základním vzděláním" = rozv_zakl, 
                 "Rozvedené se středním vzděláním bez maturity" = rozv_strbm,
                 "Rozvedené se středním vzděláním s maturitou" = rozv_strsm,
                 "Rozvedené s vysokoškolským vzděláním" = rozv_vys,
                 "Vdovy se základním vzděláním" = vdov_zakl, 
                 "Vdovy se středním vzděláním bez maturity" = vdov_strbm,
                 "Vdovy se středním vzděláním s maturitou" = vdov_strsm,
                 "Vdovy s vysokoškolským vzděláním" = vdov_vys
                 )


rodin_vzdel
max(rodin_vzdel)
names(which.max(rodin_vzdel))


#4
roky_vektor <- rodicky_source$rok_porodu
prvni_rok <- min(roky_vektor)
pocet_roku <- length(unique(roky_vektor))
ruzne_roky <- unique(rodicky_source$rok_porodu)
ruzne_roky
pocet_roku
k_zaplneni <- c()


for (i in ruzne_roky) {
  k_zaplneni[as.character(i)] <- sum(rodicky_source$rok_porodu == i) # plním vektor jménem (=číslo roku brané jako text) a hodnotou která vezme součet řádků s tím daným rokem
}
k_zaplneni


nejvic_porodu <- max(k_zaplneni)
nejmin_porodu <- min(k_zaplneni)
nejvetsi_rozdil <- nejvic_porodu - nejmin_porodu

nejvetsi_rozdil
