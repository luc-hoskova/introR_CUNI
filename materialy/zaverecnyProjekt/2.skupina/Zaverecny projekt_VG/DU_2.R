PocetChlapcov_DU2 <- DataNovorozenci %>%
  filter(
    pohlavi == 1,                 
    lecba_sal_intubace == 1,
    lecba_odd_steroidy_BPD == 1)

nrow (PocetChlapcov_DU2)

table (PocetChlapcov_DU2$porodni_hmotnost)

#alebo

PocetChlapcov_DU2 %>%
  count(porodni_hmotnost) %>%
  arrange(desc(n))

#alebo

tabulka <- table(PocetChlapcov_DU2$porodni_hmotnost)

NajcastejsiaKategoria <- names(which.max(tabulka))

NajcastejsiaKategoria

#alebo

tabulka <- table(PocetChlapcov_DU2$porodni_hmotnost)

kategoria <- names(which.max(tabulka))

case_when(
  kategoria == "1" ~ "Menej ako 1500 g",
  kategoria == "2" ~ "1500–2499 g",
  kategoria == "3" ~ "2500–3499 g",
  kategoria == "4" ~ "3500 g a viac"
)