#1
library(readr)
koncentrace <- c("vzorek1" = "75 mg/l",
                 "vzorek2" = "101 mg/l",
                 "vzorek3" = "158 mg/l",
                 "vzorek4" = "48 mg/l"); koncentrace
koncentrace <- parse_number(koncentrace); koncentrace

koncentrace <- ifelse(koncentrace > 100,"Vysoka koncentrace", ifelse
  (koncentrace >= 50 & koncentrace <= 100, "Normalni koncentrace","Nizka koncentrace"))
koncentrace

#2
n <- 200
mnozstvi <- NULL
for (i in 1:7) {n <- n*1.3
mnozstvi[i] <- n}
mnozstvi[7]

#NEBO:
mnozstviB <- c(200, rep(0,8))
for (i in 2:length(mnozstviB)) {mnozstviB[i] <- mnozstviB[i-1]*1.3}
mnozstviB[8]
identical(mnozstvi[7], mnozstviB[8])
floor(mnozstviB[8])

#Po 8 hodinach bude v kulture 1254 bakterii.

#3
mereni <- matrix(
  c(12, 15, 18, 20, 25, 30,
    8,  10, 12, 35, 40, 45),
  nrow = 4, byrow = TRUE)

rownames(mereni) <- c("Vzorek 1", "Vzorek 2",
                      "Vzorek 3", "Vzorek 4")
colnames(mereni) <- c("Latka A", "Latka B", "Latka C")
mereni

apply(mereni, 1, mean)
maximum <- apply(mereni, 2, max)
maximum[which.max(maximum)]

#4
hodnoty <- c(8.5, 3.9, 5.9, 4.0, 4.5, 9.0, 6.3, 5.1, 7.0, 4.8, 7.2, 4.2)
stav <- ifelse (hodnoty >=3.9 & hodnoty <=5.5, "Norma nalacno", ifelse 
              (hodnoty>=5.6 & hodnoty <=6.9, "Prediabetes", ifelse (hodnoty >= 7, "Cukrovka", "Divna hodnota")))
prehled <- data.frame(hodnota = hodnoty,
              stav = stav, 
           row.names=paste0("id", 1:length(hodnoty)))
prehled
