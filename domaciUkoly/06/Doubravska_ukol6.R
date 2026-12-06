#UKOL2 grafem ukaz distribuci ceny na zaklade kvality zpracovani diamantu
library(ggplot2)
diamonds
str(diamonds)
max(diamonds$price)
plot(diamonds$price ~ diamonds$cut,
     type = "p",
     xlab = "Kvalita zpracovani",
     ylab = "Cena diamantu",
     pch = 20, 
     col = "turquoise")
# popravde nevim, proc mi tam rovnou dela boxy s prumerem a odchylkama, jestli
# to dobre chapu

#UKOL1 prumerna vaha novorozence v zavisloti na jeho pohlavi a poctu starsich sourozencu
library(dplyr)
dataNewborns
str(dataNewborns)
ukol1F <- dataNewborns %>%  
  filter(sex.C == "f") %>% #vyber females
  select(prch.N, weight.C) %>% #a sloupce se sourozenci a vahou
  group_by(prch.N) %>% #dej do skupin podle poctu sourozencu
  summarize(meanWeightF = mean(weight.C)) #ukaz prumernou vahu v kazde skupine
ukol1F
ukol1M <- dataNewborns %>%  
  filter(sex.C == "m") %>% #vyber males
  select(prch.N, weight.C) %>% #a sloupce se sourozenci a vahou
  group_by(prch.N) %>% #dej do skupin podle poctu sourozencu
  summarize(meanWeightM = mean(weight.C)) #ukaz prumernou vahu v kazde skupine
ukol1M
full_join(ukol1M, ukol1F) # spoj oba tibble dohromady se vsemi hodnotami




  