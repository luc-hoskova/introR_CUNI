VrodeneVady_DetskyDomov <- DataNovorozenci %>%
  filter(
    vrozena_vada == 1,
    propusteni_duvod == 3
  ) %>%
  count(pohlavi) %>%
  mutate(
    popis_pohlavi = case_when(
      pohlavi == 1 ~ "Chlapec",
      pohlavi == 2 ~ "Dievča",
      pohlavi == 3 ~ "Nešpecifikované")) %>%
  slice_max(n)

VrodeneVady_DetskyDomov


  
