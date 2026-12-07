library(readr)
DataNovorozenci <- read_csv("Otevrena-data-NR-10-13-novorozenci-cesko.csv")

View(DataNovorozenci)

str(DataNovorozenci)

#DU_1

colSums(is.na(DataNovorozenci[, c(
  "pohlavi",
  "zpusob_porodu",
  "vaginalne_spontanne",
  "gestacni_stari",
  "porodni_hmotnost",
  "lecba_sal_masaz")]))

PocetDievcat <- DataNovorozenci[
    !is.na(DataNovorozenci[, "vaginalne_spontanne"]) &
    !is.na(DataNovorozenci[, "gestacni_stari"]) &
    !is.na(DataNovorozenci[, "porodni_hmotnost"]) &
    !is.na(DataNovorozenci[, "lecba_sal_masaz"]) &
    
    DataNovorozenci[, "pohlavi"] == 2 &
    DataNovorozenci[, "zpusob_porodu"] == 1 &
    DataNovorozenci[, "vaginalne_spontanne"] == 1 &
    DataNovorozenci[, "gestacni_stari"] == 1 &
    DataNovorozenci[, "porodni_hmotnost"] == 1 &
    DataNovorozenci[, "lecba_sal_masaz"] == 1,
]

View(PocetDievcat)

nrow(PocetDievcat)


#alebo

PocetDievcat_2 <- DataNovorozenci[
  which(
    DataNovorozenci[, "pohlavi"] == 2 &
      DataNovorozenci[, "zpusob_porodu"] == 1 &
      DataNovorozenci[, "vaginalne_spontanne"] == 1 &
      DataNovorozenci[, "gestacni_stari"] == 1 &
      DataNovorozenci[, "porodni_hmotnost"] == 1 &
      DataNovorozenci[, "lecba_sal_masaz"] == 1
  ),
]

View(PocetDievcat_2)

nrow(PocetDievcat_2)


#DU_2

colSums(is.na(DataNovorozenci[, c(
  "pohlavi",
  "lecba_sal_intubace",
  "lecba_odd_steroidy_BPD",
  "porodni_hmotnost"
)]))

PocetChlapcov <- DataNovorozenci[
  !is.na(DataNovorozenci[, "lecba_sal_intubace"]) &
    !is.na(DataNovorozenci[, "lecba_odd_steroidy_BPD"]) &
    
    DataNovorozenci[, "pohlavi"] == 1 &
    DataNovorozenci[, "lecba_sal_intubace"] == 1 &
    DataNovorozenci[, "lecba_odd_steroidy_BPD"] == 1,
]

nrow(PocetChlapcov)

table(PocetChlapcov[, "porodni_hmotnost"])

Popis_hmotnosti <- c(
  "Méně než 1500 g",
  "1500–2499 g",
  "2500–3499 g",
  "3500 g a více"
)

tabulka <- table(PocetChlapcov[, "porodni_hmotnost"])

Najcastejsia_kategoria <- which.max(tabulka)

Popis_hmotnosti[Najcastejsia_kategoria]



#DU_3


colSums(is.na(DataNovorozenci[, c(
  "vrozena_vada",
  "gestacni_stari"
)]))

VrodenaVada_GestacnyVek <- DataNovorozenci[
  !is.na(DataNovorozenci[, "vrozena_vada"]) &
    !is.na(DataNovorozenci[, "gestacni_stari"]) &
    DataNovorozenci[, "vrozena_vada"] == 1,
]

tabulka <- table(VrodenaVada_GestacnyVek[, "gestacni_stari"])

names(tabulka) <- c(
  "≤ 31+6 týždňa",
  "32+0–36+6 týždňa",
  "37+0–38+6 týždňa",
  "≥ 39+0 týždňa"
)

tabulka


#DU_4

colSums(is.na(DataNovorozenci[, c(
  "vrozena_vada",
  "propusteni_duvod",
  "pohlavi"
)]))

VrodeneVady_DetskyDomov <- DataNovorozenci[
  !is.na(DataNovorozenci[, "vrozena_vada"]) &        
    !is.na(DataNovorozenci[, "propusteni_duvod"]) &
    !is.na(DataNovorozenci[, "pohlavi"]) &
    
    DataNovorozenci[, "vrozena_vada"] == 1 &
    DataNovorozenci[, "propusteni_duvod"] == 3,
]

tabulka <- table(VrodeneVady_DetskyDomov[, "pohlavi"])

tabulka

popis_pohlavi <- c(
  "Chlapec",
  "Dievča",
  "Nešpecifikované"
)

names(tabulka) <- popis_pohlavi[as.numeric(names(tabulka))]

tabulka

najcastejsie <- which.max(tabulka)

names(tabulka)[najcastejsie]

tabulka[najcastejsie]

#alebo 2. varianta popis_pohlavi

najcastejsie <- which.max(tabulka)

kategoria <- names(tabulka)[najcastejsie]

kategoria

if (kategoria == "1") {
  popis_pohlavi <- "Chlapec"} else 
    if (kategoria == "2") {
      popis_pohlavi <- "Dievča"} else 
        if (kategoria == "3") {
          popis_pohlavi <- "Nešpecifikované"
        }

paste(
  "Najčastejšie boli prepustení do detského domova:",
  popis_pohlavi,
  "- počet:",
  tabulka[najcastejsie]
)
