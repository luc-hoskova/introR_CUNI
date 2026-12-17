library(maps)
library(ggplot2)

# Načtení mapových dat USA
usa <- map_data("state") #nacte hranice statu USA

# Vytvoření choropleth mapy
ggplot(usa, aes(x = long, y = lat, group = group, fill = region)) +
  geom_polygon(color = "white") +
  coord_quickmap() +
  theme_minimal() +
  guides(fill = "none")


#2 chloropleth podle určení hodnot
library(ggplot2)
library(maps)
library(dplyr)

# Načtení mapových dat
usa2 <- map_data("state")

# Statistická data
data <- data.frame(
  region = tolower(rownames(state.x77)), #state.x77 nacteny objekt z balicku maps
  income = state.x77[, "Income"])

# Spojení dat se zachováním pořadí souřadnic
usa2 <- dplyr::left_join(usa, data, by = "region")
  #proc ne merge? protoze prehazuje hodnoty

# Choropleth mapa
ggplot(usa2, aes(x = long, y = lat, group = group, fill = income)) +
  geom_polygon(color = "white") +
  scale_fill_gradient(low = "lightyellow", high = "darkred") +
  coord_quickmap() +
  labs(
    title = "Příjem obyvatel v jednotlivých státech USA",
    fill = "Příjem"
  ) +
  theme_minimal()

#3 mapa s body
library(ggplot2)
library(maps)

# Načtení mapových dat
world <- map_data("world")

# Načtení měst
data("world.cities")

# Vykreslení mapy
ggplot() + #vysvetlit proc mapujeme data az v geom vrstve a ne ggplot
  geom_polygon(
    data = world,
    aes(x = long, y = lat, group = group),
    fill = "lightgrey",
    color = "white"
  ) +
  geom_point(
    data = filter(world.cities, pop > 5000000),
    aes(x = long, y = lat, size = pop),
    color = "darkred",
    alpha = 0.2
  ) +
  geom_text(
    data = filter(world.cities, pop > 5000000),
    aes(x = long, y = lat, label = name),
    size = 3,
    vjust = -1,
    check_overlap = TRUE #odstran popisky co by se prekryvaly
  ) +
  scale_size_continuous( #vysvetlit toto
    name = "Počet obyvatel",
    range = c(1, 8),
    labels = scales::label_number(
      big.mark = " ",
      accuracy = 1
    )
  ) +
  coord_sf() + #zmen typ rozlozeni
  labs(
    title = "Světová města s více než pěti miliony obyvatel",
    x = "Zeměpisná délka",
    y = "Zeměpisná šířka"
  ) +
  theme_minimal()

#3 s dodge popisku
library(ggrepel)
ggplot() + 
  geom_polygon(
    data = world,
    aes(x = long, y = lat, group = group),
    fill = "lightgrey",
    color = "white"
  ) +
  geom_point(
    data = filter(world.cities, pop > 5000000),
    aes(x = long, y = lat, size = pop),
    color = "darkblue",
    alpha = 0.2
  ) +
#zde pomoci ggrepel dame rozhozeni
geom_text_repel(
  data = filter(world.cities, pop > 5000000),
  aes(x = long, y = lat, label = name),
  size = 3,
  max.overlaps = Inf,
  box.padding = 0.5,
  point.padding = 0.3) +
scale_size_continuous(
  name = "Počet obyvatel",
  range = c(1, 8),
  labels = scales::label_number(
    big.mark = " ",
    accuracy = 1)) +
coord_sf() +
  labs(
    title = "Světová města s více než pěti miliony obyvatel",
    x = "Zeměpisná délka",
    y = "Zeměpisná šířka"
  ) +
  theme_minimal()
