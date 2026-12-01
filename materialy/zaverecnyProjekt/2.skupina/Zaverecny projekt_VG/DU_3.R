PocetNovorodencov_DU3 <- DataNovorozenci %>%
  filter(vrozena_vada == 1) %>%
  count(gestacni_stari)

PocetNovorodencov_DU3

#alebo

VrodenaVada_GestacnyVek <- DataNovorozenci %>%
  filter(vrozena_vada == 1) %>%
  count(gestacni_stari) %>%
  mutate(
    kategorie_gestacniho_veku = case_when(
      gestacni_stari == 1 ~ "≤ 31+6 týždňa",
      gestacni_stari == 2 ~ "32+0–36+6 týždňa",
      gestacni_stari == 3 ~ "37+0–38+6 týždňa",
      gestacni_stari == 4 ~ "≥ 39+0 týždňa"))

VrodenaVada_GestacnyVek
