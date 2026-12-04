library(dplyr)
library(ggplot2)
dataNewborns <- read.delim("06/newborns.txt")
str(dataNewborns)
head(dataNewborns)
dataNewborns <- na.omit(dataNewborns) #a zjistila sis nejdřiv, ze nejake mame?
dataNewborns$sex.C <- as.factor(dataNewborns$sex.C)
# 1. Z datasetu datanewborns zobrazte průměrnou váhu novorozence v závislosti na
# jeho pohlaví a počtu starších sourozenců.0,1,2,3,4,5,6,7,8,9,0,1,2,3,4,5,6,7,8,9
unique(dataNewborns$prch.N)
prumery <- data.frame(pocetSourozencu=c(0:9,0:9),
                      pohlaví=c(rep("m",10),rep("f",10)),
                      prumerVahy = c(
          mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 0]),
          #pozor, tady ti to kvuli carce navic nepobezi, navic ti chybi zavorky

#zkus si opravdu pouzit group_by, takto je to opravdu hodne neefektivni
mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 1]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 2]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 3]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 4]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 5]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 6]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 7]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 8]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "m" &
                    dataNewborns$prch.N == 9]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 0]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 1]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 2]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 3]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 4]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 5]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 6]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 7]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 8]),

mean(dataNewborns$weight.C[
          dataNewborns$sex.C == "f" &
                    dataNewborns$prch.N == 9]))); prumery
prumeryBezNaN <- prumery[!is.na(prumery$prumerVahy), ]
ggplot(data = prumeryBezNaN,
       aes(x = pocetSourozencu,
           y = prumerVahy,
           fill = pohlaví)) +
          geom_col(position = "dodge")

# 2. Máme dataset diamonds v R, která v sobě obsahuje informace o typu a hodnotě
# jednotlivých diamantů. Pomocí grafu ukaž, jaká je distribuce ceny (price) na 
# základě kvality zpracování (cut).
str(diamonds)
head(diamonds)
diamonds$cut <- as.factor(diamonds$cut)
ggplot(data=diamonds, aes(x= cut, y=price)) +
          geom_point()

#opravdu nam to ukazuje distribuci? vzdyt z toho nic nepozname :(
