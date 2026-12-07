#07. lekce
#PROCVICENI BOXPLOT
str(ToothGrowth)

ggplot(ToothGrowth,
       aes(x = factor(dose), #protoze jinak numericka hodnota
           y = len,
           fill = supp)) +
  geom_boxplot() +
  geom_jitter(
    color = "black",
    alpha = 0.5,
    position = position_jitterdodge(
      jitter.width = 0.1,
      dodge.width = 0.75
    )
  ) +
  labs(
    title = "Délka narostlého zubu podle dávky vitamínu C",
    x = "Dávka vitamínu C",
    y = "Délka zubu",
    fill = "Suplement"
  ) +
  scale_x_discrete(
    labels = c("0.5 mg", "1.0 mg", "2.0 mg")
  ) +
  scale_fill_discrete(
    labels = c("Pomerančová šťáva (OJ)",
               "Vitamín C (VC)")
  ) +
  theme_minimal()

#PROCVICENI VIOLIN PLOT
str(midwest)
ggplot(midwest,
       aes(x = state,
           y = percbelowpoverty,
           fill = state)) + #nemusi byt faktor protoze jako chr tak diskretni
  geom_violin(alpha = 0.4) +
  geom_boxplot(
    width = 0.15,
    fill = "white"
  ) +
  labs(
    title = "Podíl obyvatel pod hranicí chudoby podle státu",
    x = "Stát",
    y = "Podíl obyvatel pod hranicí chudoby pro jednotlivé okresy (%)",
    fill = "Stát"
  ) +
  theme_minimal()

#SAMOSTATNE CVICENI
library(readxl)
znalostJazyka <- read_excel("znalostJazyka.xlsx", 
                            sheet = "Výsledky_scores")
str(znalostJazyka)
head(znalostJazyka)

identical(znalostJazyka$ID...1, znalostJazyka$ID...11)

which(apply(is.na(znalostJazyka), 2, sum) == nrow(znalostJazyka))
which(colSums(is.na(znalostJazyka)) == nrow(znalostJazyka))

znalostJazyka <- znalostJazyka %>%
  select(-ID...1:-ID...11) %>%
  rename(
    ID = ID...51,
    uroven = A1_uroven...52,
    dominantni_jazyk = A7_dominantní_jazyk
  ) %>%
  relocate(ID:dominantni_jazyk, celkove_score) %>%
  mutate(
    dominantni_jazyk = replace(
      dominantni_jazyk,
      dominantni_jazyk == "ru",
      "Ruština"
    ),
    dominantni_jazyk = replace(
      dominantni_jazyk,
      dominantni_jazyk == "ua",
      "Ukrajinština"
    )
  ) %>%
  mutate(across(1:3, as.factor))

str(znalostJazyka)

ggplot(znalostJazyka,
       aes(x = dominantni_jazyk,
           y = celkove_score,
           fill = dominantni_jazyk)) + 
  geom_boxplot() + 
  geom_jitter(width = 0.1) +
  labs(
    title = "Celkové skóre v testech podle dominantního jazyka žáka",
    x = "Dominantní jazyk",
    y = "Celkové skóre",
    fill = "Dominantní jazyk") +
  theme_minimal()