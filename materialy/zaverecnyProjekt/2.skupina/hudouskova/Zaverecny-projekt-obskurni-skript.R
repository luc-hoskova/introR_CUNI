library(readr)
rodicky <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv")
View(Otevrena_data_NR_12_16_rodicky_cesko)

rodickySubset0 <- cbind.data.frame(rodicky[,"rok_porodu", drop=FALSE], rodicky[,"kraj_bydliste", drop=FALSE], rodicky[,"rodinny_stav", drop=FALSE], 
                                   rodicky[,"vzdelani", drop=FALSE], rodicky[,"zpusob_porodu", drop=FALSE], rodicky[,"delka_hospitalizace", drop=FALSE], 
                                   rodicky[,"poruchy_placentace_vcestna_placenta", drop=FALSE], rodicky[,"komplikace_teh_abrupce_placenty", drop=FALSE], 
                                   rodicky[,"komplikace_por_ztratakrve", drop=FALSE], rodicky[,"komplikace_por_hysterektomie", drop=FALSE])
str(rodickySubset0)

#1
roky0 <- na.omit(rodickySubset0[as.factor(rodickySubset0$poruchy_placentace_vcestna_placenta) == 1 & 
                          as.factor(rodickySubset0$komplikace_teh_abrupce_placenty) == 1 &
                          as.factor(rodickySubset0$komplikace_por_ztratakrve) == 1 &
                          as.factor(rodickySubset0$komplikace_por_hysterektomie) == 1, "rok_porodu"])
roky0
jednotliveRoky0 <- unique(roky0)
jednotliveRoky0

pocet0 <- NULL
for (i in 1:length(jednotliveRoky0)) {pocet0[i] <- (sum(jednotliveRoky0[i] == roky0))}
pocet0

vcestnaPlacentaTab0 <- data.frame (rok = jednotliveRoky0, 
                                   pocet = pocet0)
vcestnaPlacentaTab0

#2
medianHospitalizace0 <- median(na.omit(rodickySubset0[as.factor(rodickySubset0$zpusob_porodu) == "2", "delka_hospitalizace"]))
medianHospitalizace0

#5 dni

#3
levels(as.factor(rodickySubset0$vzdelani))
levels(as.factor(rodickySubset0$rodinny_stav))

Vzdel0 <- c(1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4)
Stav0 <- rep(1:4, 4)

length(Vzdel0)
length(Stav0)

rodickySum0 <- NULL
for (i in 1:16) {rodickySum0[i] <- sum(rodickySubset0$vzdelani == Vzdel0[i] & rodickySubset0$rodinny_stav == Stav0[i])}
rodickySum0

which(rodickySum0 == max(rodickySum0))
Vzdel0[10]
Stav0[10]


#Vzdel0[10] == 3 (SS s maturitou), Stav0[10] == 2 (vdana)

# uplne hloupe by slo vypisovat pro vsechny kombinace postupne:
# rodickySumA <- sum(rodickySubset0$vzdelani == "1" & rodickySubset0$rodinny_stav == "1")
# a potom zjistit kombinaci s nejvyssi hodnotou; ale to se mi nechtelo

#4
levels(as.factor(rodickySubset0$rok_porodu)) 
rokyPorodu0 <- c(2000:2025)
pocetPorodu0 <- NULL
for (i in 1:length(rokyPorodu0)) {pocetPorodu0[i] <- sum(rodickySubset0$rok_porodu == rokyPorodu0[i])}
pocetPorodu0
max(pocetPorodu0)- min(pocetPorodu0)


#41412

# opet by slo otrocky vypisovat pro vsechny pripady postupne:
# pocetPoroduA <- sum(rodickySubset0$rok_porodu == "2000")
# a potom zjistit rozdil mezi nejvyssi a nejnizsi hodnotou; to se mi taky nechtelo
