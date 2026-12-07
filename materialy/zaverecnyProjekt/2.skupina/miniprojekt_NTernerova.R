df <- read.csv(
  file = "Otevrena-data-NR-10-13-novorozenci-cesko.csv"
)
str(df)

# 1) Kolik holčiček narozených spontánním vaginálním porodem v gestačním stáří menším či rovno 31+ 6 týdnu těhotenství, které vážily méně než 1500 g, potřebovalo na sále masáž srdce?
# Holčičky
p2 <- df[df$pohlavi == 2, ]
# Narozené spontánním vaginálním porodem
## Není to NA
p2v <- p2[!is.na(p2$vaginalne_spontanne), ]
## Je to spontánní vaginální porod
p2v1 <- p2v[p2v$vaginalne_spontanne == 1, ]
# gestačním stáří menším či rovno 31+6 týdnu těhotenství
## Není to NA
p2v1g <- p2v1[!is.na(p2v1$gestacni_stari), ]
## Je to gestační stáří menším či rovno 31+6 týdnu
p2v1g1 <- p2v1g[p2v1g$gestacni_stari == 1, ]
# které vážily méně než 1500 g
## Není to NA
p2v1g1ph <- p2v1g1[!is.na(p2v1g1$porodni_hmotnost), ]
## Je to gestační stáří menším či rovno 31+6 týdnu
p2v1g1ph1 <- p2v1g1ph[p2v1g1ph$porodni_hmotnost == 1, ]
# potřebovalo na sále masáž srdce?
## Není to NA
p2v1g1ph1lsm <- p2v1g1ph1[!is.na(p2v1g1ph1$lecba_sal_masaz), ]
## Potřebovalo na sále masáž srdce
p2v1g1ph1lsm1 <- p2v1g1ph1lsm[p2v1g1ph1lsm$lecba_sal_masaz == 1, ]

nrow(p2v1g1ph1lsm1)

# 2) Jaká je nejčastější kategorie porodní hmotnosti pro chlapce, kteří po narození vyžadovali léčbu na sále intubací, která pak na oddělení pokračovala léčbou bronchopulmonální dysplázie pomocí steroidů?

str(df)

# pro chlapce
p1 <- df[df$pohlavi == 1, ]
# po narození vyžadovali léčbu na sále intubací
## Není to NA
p1lsi <- p1[!is.na(p1$lecba_sal_intubace), ]
## Potřebovalo na sále masáž srdce
p1lsi1 <- p1lsi[p1lsi$lecba_sal_intubace == 1, ]
# která pak na oddělení pokračovala léčbou bronchopulmonální dysplázie pomocí steroidů
## Není to NA
p1lsi1s <- p1lsi1[!is.na(p1lsi1$lecba_odd_steroidy_BPD), ]
## Potřebovalo na sále masáž srdce
## lecba_odd_steroidy_BPD
p1lsi1s1 <- p1lsi1s[p1lsi1s$lecba_odd_steroidy_BPD == 1, ]
table(p1lsi1s1$porodni_hmotnost)
# Méně než 1500g

# 3) U kolika novorozenců byla zjištěna vrozená vada pro každou kategorii gestačního věku?

str(df)

min_category <- min(df$gestacni_stari, na.rm = TRUE)
max_category <- max(df$gestacni_stari, na.rm = TRUE)
cats <- min_category:max_category
counts <- numeric(length(cats))
names(counts) <- cats

for (i in cats) {
  df_local <- df[df$gestacni_stari == i, ]
  local_sum <- sum(df_local$vrozena_vada, na.rm = TRUE)
  counts[i] <- local_sum
}

print(counts)

# 4) Které děti s vrozenou vadou byly častěji propuštěni z nemocnice do dětského domova, chlapci nebo děvčata?

# Které děti s vrozenou vadou
vv <- df[!is.na(df$vrozena_vada), ]
vv1 <- vv[vv$vrozena_vada == 1, ]

# propuštěni z nemocnice do dětského domova
vv1p <- vv[!is.na(vv$propusteni_duvod), ]
vv1p3 <- vv1p[vv1p$propusteni_duvod == 3, ]

table(vv1p3$pohlavi) # Chlapec
