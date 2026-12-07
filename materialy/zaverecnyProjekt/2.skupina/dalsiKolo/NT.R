df <- read.csv(
  file = "Otevrena-data-NR-10-13-novorozenci-cesko.csv"
)
str(df)

#1
p2 <- df[df$pohlavi == 2, ]
p2v <- p2[!is.na(p2$vaginalne_spontanne), ]
p2v1 <- p2v[p2v$vaginalne_spontanne == 1, ]
p2v1g <- p2v1[!is.na(p2v1$gestacni_stari), ]
p2v1g1 <- p2v1g[p2v1g$gestacni_stari == 1, ]
p2v1g1ph <- p2v1g1[!is.na(p2v1g1$porodni_hmotnost), ]
p2v1g1ph1 <- p2v1g1ph[p2v1g1ph$porodni_hmotnost == 1, ]
p2v1g1ph1lsm <- p2v1g1ph1[!is.na(p2v1g1ph1$lecba_sal_masaz), ]
p2v1g1ph1lsm1 <- p2v1g1ph1lsm[p2v1g1ph1lsm$lecba_sal_masaz == 1, ]
nrow(p2v1g1ph1lsm1)

#2
str(df)
p1 <- df[df$pohlavi == 1, ]
p1lsi <- p1[!is.na(p1$lecba_sal_intubace), ]
p1lsi1 <- p1lsi[p1lsi$lecba_sal_intubace == 1, ]
p1lsi1s <- p1lsi1[!is.na(p1lsi1$lecba_odd_steroidy_BPD), ]
p1lsi1s1 <- p1lsi1s[p1lsi1s$lecba_odd_steroidy_BPD == 1, ]
which.max(table(p1lsi1s1$porodni_hmotnost))

#3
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

#4
vv <- df[!is.na(df$vrozena_vada), ]
vv1 <- vv[vv$vrozena_vada == 1, ]
vv1p <- vv[!is.na(vv$propusteni_duvod), ]
vv1p3 <- vv1p[vv1p$propusteni_duvod == 3, ]
which.max(table(vv1p3$pohlavi))
