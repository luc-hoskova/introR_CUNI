library(readxl)
library(tidyverse)
znalostJazyka <- read_excel("znalostJazyka.xlsx", 
                            sheet = "Výsledky_scores")
str(znalostJazyka)
head(znalostJazyka)

identical(znalostJazyka$ID...1, znalostJazyka$ID...11)
which(colSums(is.na(znalostJazyka)) == nrow(znalostJazyka))

znalostJazyka <- znalostJazyka %>%
  select(-ID...1:-ID...11) %>%
  rename(
    ID = ID...51,
    uroven = A1_uroven...52,
    dominantni_jazyk = A7_dominantní_jazyk
  ) %>%
  relocate(ID:dominantni_jazyk) %>%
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

##############

butyrobetaine <- read.delim2("butyrobetaine.txt")
str(butyrobetaine)

butyrobetaine <- butyrobetaine %>%
  mutate(across(-3, as.factor))

butyrobetaine %>%
  count(group, material)

ggplot(butyrobetaine) +
  aes(group, butyrobetaine, fill = material) +
  geom_boxplot()

#######################

library(readxl)
library(dplyr)
library(tidyr)
library(purrr)

raw <- read_excel(
  "metabolity.xlsx",
  col_names = FALSE
)

# -----------------------
# sample metadata
# -----------------------

sample_info <- tibble(
  sample_id = as.character(unlist(raw[1, 10:57])),
  matrix = as.character(unlist(raw[3, 10:57])),
  sample_name = as.character(unlist(raw[4, 10:57])),
  info1 = as.factor(unlist(raw[5, 10:57])),
  info2 = as.factor(unlist(raw[6, 10:57])),
  info3 = as.factor(unlist(raw[7, 10:57])),
  info4 = as.factor(unlist(raw[8, 10:57])))

# -----------------------
# metabolite data
# -----------------------

metabolites <- raw[-(1:8), ]

names(metabolites) <- c(
  as.character(unlist(raw[9, 1:9])),
  sample_info$sample_id)

metabolites <- metabolites[-1,]

# -----------------------
# long format
# -----------------------

metabolites_long <- metabolites %>%
  pivot_longer(
    cols = all_of(sample_info$sample_id),
    names_to = "sample_id",
    values_to = "abundance"
  ) %>%
  left_join(sample_info, by = "sample_id")

# result
glimpse(metabolites_long)
  