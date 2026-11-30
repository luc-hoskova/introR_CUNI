library(readxl)
library(readr)
library(tidyr)

library(readxl)


library(readr)
data <- read.csv("Otevrena-data-NR-10-13-novorozenci-cesko.csv")

dim(data)
head(data)
str(data)

data$cislo_radku <- 1:nrow(data)


#1
holcicky <- data[data$pohlavi == 2, ]
porod <- data[data$vaginalne_spontanne == 1, ]
gestacnistari <- data[data$gestacni_stari == 1, ]
vaha <- data[data$porodni_hmotnost == 1, ]
masazsrdce <- data[data$lecba_sal_masaz == 1, ]

tab_kolik <- rep(0, nrow(data))

for (. in holcicky$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik[.] <- tab_kolik[.] + 1
  }
}
for (. in porod$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik[.] <- tab_kolik[.] + 1
  }
}
for (. in gestacnistari$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik[.] <- tab_kolik[.] + 1
  }
}
for (. in vaha$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik[.] <- tab_kolik[.] + 1
  }
}
for (. in masazsrdce$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik[.] <- tab_kolik[.] + 1
  }
}

holcicky_vsechno <- data[tab_kolik == 5, ]

pocet_holcicek <- 0
for (. in holcicky_vsechno$cislo_radku) {
  if (!is.na(.)) {
    pocet_holcicek <- pocet_holcicek + 1
  }
}
pocet_holcicek


#2
chlapci <- data[data$pohlavi == 1, ]
intubace <- data[data$lecba_sal_intubace == 1, ]
steroidy <- data[data$lecba_odd_steroidy_BPD == 1, ]

tab_kolik2 <- rep(0, nrow(data))

for (. in chlapci$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik2[.] <- tab_kolik2[.] + 1
  }
}
for (. in intubace$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik2[.] <- tab_kolik2[.] + 1
  }
}
for (. in steroidy$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik2[.] <- tab_kolik2[.] + 1
  }
}

chlapci_vsechno <- data[tab_kolik2 == 3, ]

hmotnost1 <- 0
hmotnost2 <- 0
hmotnost3 <- 0
hmotnost4 <- 0

for (. in chlapci_vsechno$porodni_hmotnost) {
  if (!is.na(.)) {
    if (. == 1) {
      hmotnost1 <- hmotnost1 + 1
    }
    if (. == 2) {
      hmotnost2 <- hmotnost2 + 1
    }
    if (. == 3) {
      hmotnost3 <- hmotnost3 + 1
    }
    if (. == 4) {
      hmotnost4 <- hmotnost4 + 1
    }
  }
}

hmotnosti <- c(hmotnost1, hmotnost2, hmotnost3, hmotnost4)
hmotnosti

nejvetsi <- 1
for (. in 1:4) {
  if (hmotnosti[.] > hmotnosti[nejvetsi]) {
    nejvetsi <- .
  }
}

nejcastejsi <- c("mene nez 1500 g", "1500-2499 g", "2500-3499 g", "3500 g a vice")[nejvetsi]
nejcastejsi

#3

vrozenavada <- data[data$vrozena_vada == 1, ]

vada_gest1 <- vrozenavada[vrozenavada$gestacni_stari == 1, ]
vada_gest2 <- vrozenavada[vrozenavada$gestacni_stari == 2, ]
vada_gest3 <- vrozenavada[vrozenavada$gestacni_stari == 3, ]
vada_gest4 <- vrozenavada[vrozenavada$gestacni_stari == 4, ]

pocet1 <- 0
for (. in vada_gest1$cislo_radku) {
  if (!is.na(.)) {
    pocet1 <- pocet1 + 1
  }
}
pocet2 <- 0
for (. in vada_gest2$cislo_radku) {
  if (!is.na(.)) {
    pocet2 <- pocet2 + 1
  }
}
pocet3 <- 0
for (. in vada_gest3$cislo_radku) {
  if (!is.na(.)) {
    pocet3 <- pocet3 + 1
  }
}
pocet4 <- 0
for (. in vada_gest4$cislo_radku) {
  if (!is.na(.)) {
    pocet4 <- pocet4 + 1
  }
}

print("do 31+6 tydne")
pocet1
print("32+0 az 36+6")
pocet2
print("37+0 az 38+6")
pocet3
print("39+0 a vice")
pocet4

pocty <- c(pocet1, pocet2, pocet3, pocet4)
pocty

nazvy <- c("do 31+6 tydne", "32+0 az 36+6", "37+0 az 38+6", "39+0 a vice")

for (. in 1:4) {
  print(nazvy[.])
  print(pocty[.])
}

#4

vrozenavada <- data[data$vrozena_vada == 1, ]
domov <- data[data$propusteni_duvod == 3, ]

tab_kolik4 <- rep(0, nrow(data))

for (. in vrozenavada$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik4[.] <- tab_kolik4[.] + 1
  }
}
for (. in domov$cislo_radku) {
  if (!is.na(.)) {
    tab_kolik4[.] <- tab_kolik4[.] + 1
  }
}

vada_domov <- data[tab_kolik4 == 2, ]

chlapci_domov <- vada_domov[vada_domov$pohlavi == 1, ]
holcicky_domov <- vada_domov[vada_domov$pohlavi == 2, ]

pocet_chlapcu_domov <- 0
for (. in chlapci_domov$cislo_radku) {
  if (!is.na(.)) {
    pocet_chlapcu_domov <- pocet_chlapcu_domov + 1
  }
}
pocet_holcicek_domov <- 0
for (. in holcicky_domov$cislo_radku) {
  if (!is.na(.)) {
    pocet_holcicek_domov <- pocet_holcicek_domov + 1
  }
}

pocet_chlapcu_domov
pocet_holcicek_domov

pocty <- c(pocet_chlapcu_domov, pocet_holcicek_domov)
pocty

nejvetsi <- 1
for (. in 1:2) {
  if (pocty[.] > pocty[nejvetsi]) {
    nejvetsi <- .
  }
}

casteji <- c("chlapci", "holcicky")[nejvetsi]
casteji