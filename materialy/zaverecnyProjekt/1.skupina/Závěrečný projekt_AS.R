library(dplyr)
rodicky <- read.csv("Otevrena-data-NR-12-16-rodicky-cesko.csv", 
                                                 na = "NA")
head(rodicky)
str(rodicky)

#1) Kolik rodiček, u kterých byla diagnostikována porucha vcestné placenty, 
# utrpělo při porodu komplikaci v podobě abrupce placenty,  
# ztrátu krve více než 500 ml
# a nakonec jim byla provedena porodní hysterektomie?
# A v jakých letech byly tyto porody provedeny?

rodicky[,c("rok_porodu","poruchy_placentace_vcestna_placenta","komplikace_teh_abrupce_placenty","komplikace_por_ztratakrve","komplikace_por_hysterektomie")]
rok <- rodicky[,c("rok_porodu")]
rok2 <- as.factor(c(rok))
vcestna_placenta <- rodicky[,c("poruchy_placentace_vcestna_placenta")]
vcestna_placenta2 <- as.factor(c(vcestna_placenta))
abrupce_placenty <- rodicky[,c("komplikace_teh_abrupce_placenty")]
abrupce_placenty2 <- as.factor(c(abrupce_placenty))
por_ztratakrve <- rodicky[,c("komplikace_por_ztratakrve")]
por_ztratakrve2 <- as.factor(c(por_ztratakrve))
por_hysterektomie <- rodicky[,c("komplikace_por_hysterektomie")]
por_hysterektomie2 <- as.factor(c(por_hysterektomie))
rodicky2 <- data.frame(rok2,vcestna_placenta2,abrupce_placenty2,por_ztratakrve2,por_hysterektomie2);rodicky2
rodicky3 <- rodicky2[rodicky2[,2] == 1&rodicky2[,3] == 1&rodicky2[,4] == 1&rodicky2[,5] == 1,]
rodicky3[,1]
roky3 <- c(2012, 2015, 2016, 2017, 2021, 2023)
pocty <- c(sum(rodicky3[,1] == 2012, na.rm = TRUE),
          sum(rodicky3[,1] == 2015, na.rm = TRUE),
          sum(rodicky3[,1] == 2016, na.rm = TRUE),
          sum(rodicky3[,1] == 2017, na.rm = TRUE),
          sum(rodicky3[,1] == 2021, na.rm = TRUE),
          sum(rodicky3[,1] == 2023, na.rm = TRUE))
vysledek <- data.frame(roky3, pocty)
vysledek

#2) Jaký je medián kategorie všech rodiček rodících císařským řezem pro délku hospitalizace?
SC <- rodicky[,c("zpusob_porodu")]
Hospitalizace <- rodicky[,c("delka_hospitalizace")]
rodicky4 <- data.frame(SC,Hospitalizace); rodicky4
rodicky5 <- rodicky4[rodicky4[,1]==2,];rodicky5
median(rodicky5[,2],na.rm = TRUE)

#3) Jaká je nejčastější kombinace rodinného stavu a vzdělání? Např.: nejvíce dětí se narodilo vdovám se základním vzděláním.
rodinny_stav <- rodicky[,c("rodinny_stav")]
unique(rodinny_stav)
vzdelani <- rodicky[,c("vzdelani")]
unique(vzdelani)
rodicky6 <- data.frame(rodinny_stav,vzdelani);rodicky6
stav00 <- rodicky6[rodicky6[,1]==0&rodicky6[,2]==0,]
Stav00 <- nrow(stav00)

stav01 <- rodicky6[rodicky6[,1]==0&rodicky6[,2]==1,]
Stav01 <- nrow(stav01)

stav02 <- rodicky6[rodicky6[,1]==0&rodicky6[,2]==2,]
Stav02 <- nrow(stav02)

stav03 <- rodicky6[rodicky6[,1]==0&rodicky6[,2]==3,]
Stav03 <- nrow(stav03)

stav04 <- rodicky6[rodicky6[,1]==0&rodicky6[,2]==4,]
Stav04 <- nrow(stav04)

stav10 <- rodicky6[rodicky6[,1]==1&rodicky6[,2]==0,]
Stav10 <- nrow(stav10)

stav11 <- rodicky6[rodicky6[,1]==1&rodicky6[,2]==1,]
Stav11 <- nrow(stav11)

stav12 <- rodicky6[rodicky6[,1]==1&rodicky6[,2]==2,]
Stav12 <- nrow(stav12)

stav13 <- rodicky6[rodicky6[,1]==1&rodicky6[,2]==3,]
Stav13 <- nrow(stav13)

stav14 <- rodicky6[rodicky6[,1]==1&rodicky6[,2]==4,]
Stav14 <- nrow(stav14)

stav20 <- rodicky6[rodicky6[,1]==2&rodicky6[,2]==0,]
Stav20 <- nrow(stav20)

stav21 <- rodicky6[rodicky6[,1]==2&rodicky6[,2]==1,]
Stav21 <- nrow(stav21)

stav22 <- rodicky6[rodicky6[,1]==2&rodicky6[,2]==2,]
Stav22 <- nrow(stav22)

stav23 <- rodicky6[rodicky6[,1]==2&rodicky6[,2]==3,]
Stav23 <- nrow(stav23)

stav24 <- rodicky6[rodicky6[,1]==2&rodicky6[,2]==4,]
Stav24 <- nrow(stav24)

stav30 <- rodicky6[rodicky6[,1]==3&rodicky6[,2]==0,]
Stav30 <- nrow(stav30)

stav31 <- rodicky6[rodicky6[,1]==3&rodicky6[,2]==1,]
Stav31 <- nrow(stav31)

stav32 <- rodicky6[rodicky6[,1]==3&rodicky6[,2]==2,]
Stav32 <- nrow(stav32)

stav33 <- rodicky6[rodicky6[,1]==3&rodicky6[,2]==3,]
Stav33 <- nrow(stav33)

stav34 <- rodicky6[rodicky6[,1]==3&rodicky6[,2]==4,]
Stav34 <- nrow(stav34)

stav40 <- rodicky6[rodicky6[,1]==4&rodicky6[,2]==0,]
Stav40 <- nrow(stav40)

stav41 <- rodicky6[rodicky6[,1]==4&rodicky6[,2]==1,]
Stav41 <- nrow(stav41)

stav42 <- rodicky6[rodicky6[,1]==4&rodicky6[,2]==2,]
Stav42 <- nrow(stav42)

stav43 <- rodicky6[rodicky6[,1]==4&rodicky6[,2]==3,]
Stav43 <- nrow(stav43)

stav44 <- rodicky6[rodicky6[,1]==4&rodicky6[,2]==4,]
Stav44 <- nrow(stav44)

pocty_stavu <- c(Stav00,Stav01,Stav02,Stav03,Stav04,
                 Stav10,Stav11,Stav12,Stav13,Stav14,
                 Stav20,Stav21,Stav22,Stav23,Stav24,
                 Stav30,Stav31,Stav32,Stav33,Stav34,
                 Stav40,Stav41,Stav42,Stav43,Stav44)
max(pocty_stavu)
which(pocty_stavu == max(pocty_stavu))
vysledek <- data.frame(pocty_stavu,
                       ID=c("Stav00","Stav01","Stav02","Stav03","Stav04",
                            "Stav10","Stav11","Stav12","Stav13","Stav14",
                            "Stav20","Stav21","Stav22","Stav23","Stav24",
                            "Stav30","Stav31","Stav32","Stav33","Stav34",
                            "Stav40","Stav41","Stav42","Stav43","Stav44"));vysledek
vysledek[vysledek[,1] == max(vysledek[,1]),]

#Řešení úkolu 3) Stav23 = Nejvíce dětí se narodilo vdaným ženám (vč.družek) se SŠ s maturitou.
#4) Jaký je rozdíl v počtu narozených dětí mezi roky s nejvyšším a nejnižším počtem porodů?
rok <- rodicky[,c("rok_porodu")];rok
unique(rok)
roky_porodu <- data.frame(rok); roky_porodu
R2025 <- roky_porodu[roky_porodu[,1]==2025,]
r2025 <- length(R2025)

R2024 <- roky_porodu[roky_porodu[,1]==2024,]
r2024 <- length(R2024)

R2023 <- roky_porodu[roky_porodu[,1]==2023,]
r2023 <- length(R2023)

R2022 <- roky_porodu[roky_porodu[,1]==2022,]
r2022 <- length(R2022)

R2021 <- roky_porodu[roky_porodu[,1]==2021,]
r2021 <- length(R2021)

R2020 <- roky_porodu[roky_porodu[,1]==2020,]
r2020 <- length(R2020)

R2019 <- roky_porodu[roky_porodu[,1]==2019,]
r2019 <- length(R2019)

R2018 <- roky_porodu[roky_porodu[,1]==2018,]
r2018 <- length(R2018)

R2017 <- roky_porodu[roky_porodu[,1]==2017,]
r2017 <- length(R2017)

R2016 <- roky_porodu[roky_porodu[,1]==2016,]
r2016 <- length(R2016)

R2015 <- roky_porodu[roky_porodu[,1]==2015,]
r2015 <- length(R2015)

R2014 <- roky_porodu[roky_porodu[,1]==2014,]
r2014 <- length(R2014)

R2013 <- roky_porodu[roky_porodu[,1]==2013,]
r2013 <- length(R2013)

R2012 <- roky_porodu[roky_porodu[,1]==2012,]
r2012 <- length(R2012)

R2011 <- roky_porodu[roky_porodu[,1]==2011,]
r2011 <- length(R2011)

R2010 <- roky_porodu[roky_porodu[,1]==2010,]
r2010 <- length(R2010)

R2009 <- roky_porodu[roky_porodu[,1]==2009,]
r2009 <- length(R2009)

R2008 <- roky_porodu[roky_porodu[,1]==2008,]
r2008 <- length(R2008)

R2007 <- roky_porodu[roky_porodu[,1]==2007,]
r2007 <- length(R2007)

R2006 <- roky_porodu[roky_porodu[,1]==2006,]
r2006 <- length(R2006)

R2005 <- roky_porodu[roky_porodu[,1]==2005,]
r2005 <- length(R2005)

R2004 <- roky_porodu[roky_porodu[,1]==2004,]
r2004 <- length(R2004)

R2003 <- roky_porodu[roky_porodu[,1]==2003,]
r2003 <- length(R2003)

R2002 <- roky_porodu[roky_porodu[,1]==2002,]
r2002 <- length(R2002)

R2001 <- roky_porodu[roky_porodu[,1]==2001,]
r2001 <- length(R2001)

R2000 <- roky_porodu[roky_porodu[,1]==2000,]
r2000 <- length(R2000)
pocet <- data.frame(roky_porodu=c(2000,2001,2002,2003,2004,2005,2006,2007,2008,
                                  2009,2010,2011,2012,2013,2014,2015,2016,2017,
                                  2018,2019,2020,2021,2022,2023,2024,2025),
                    pocet_narozenych=c(r2000,r2001,r2002,r2003,r2004,
                                  r2005,r2006,r2007,r2008,r2009,
                                  r2010,r2011,r2012,r2013,r2014,
                                  r2015,r2016,r2017,r2018,r2019,
                                  r2020,r2021,r2022,r2023,r2024,
                                  r2025));pocet
max(pocet[,2])-min(pocet[,2])