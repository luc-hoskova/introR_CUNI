library(readr)
library(dplyr)
library(ggplot2)
newborns <- read.delim("newborns.txt"); newborns
str(newborns)

#1
newbornsA <- newborns %>%
  select(prch.N, sex.C, weight.C) #je select potrebaM
newbornsA
newbornsAmod <- newbornsA %>%
  mutate(prch.N = as.factor(prch.N), 
         sex.C = as.factor(sex.C), 
         weight.C = as.numeric(weight.C)) #a integer neni numeric? ;]
newbornsAmod
newbornsAmod <- na.omit(newbornsAmod)
levels(as.factor(newbornsAmod$prch.N))
levels(as.factor(newbornsAmod$sex.C))

newbornsF <- newbornsAmod %>%
  filter(sex.C == "f") %>%
  group_by(prch.N) %>%
  summarise(prumerF = mean(weight.C))
newbornsF
newbornsF <- newbornsF %>%
  add_row(prch.N = "8", prumerF = NA) %>% #chvalim za toto pridani
  arrange(prch.N)
newbornsF

newbornsM <- newbornsAmod %>%
  filter(sex.C == "m") %>%
  group_by(prch.N) %>%
  summarise(prumerM = mean(weight.C))
newbornsM
newbornsM <- newbornsM %>%
  add_row(prch.N = "9", prumerM = NA)
newbornsM

newbornsPrumer <- data.frame(newbornsF$prch.N, newbornsF$prumerF, newbornsM$prumerM)
newbornsPrumer

newbornsPrumer <- newbornsPrumer %>%
  rename(sourozenci = newbornsF.prch.N, 
                vahaF = newbornsF.prumerF, 
                vahaM = newbornsM.prumerM)
newbornsPrumer

newbornsPrumerCelk <- mean(c(newbornsPrumer$vahaF, newbornsPrumer$vahaM), na.rm=TRUE)
newbornsPrumerCelk

ggplot(data = newbornsPrumer,
       aes(x = sourozenci)) +
  geom_point(aes(y = vahaF, color = "Dívky")) +
  geom_point(aes(y = vahaM, color = "Chlapci")) +
  labs(title = "Závislost hmotnosti na pohlaví a počtu starších sourozenců", 
       x = "Počet sourozenců",
       y = "Průměrná hmotnost",
       color = "Pohlaví") +
  scale_fill_manual(values = c("Dívky" = "red", #pozor, nemame v datasetu hodnotu ani divky ani chlapci
                                "Chlapci" = "blue")) +
  geom_hline(yintercept = newbornsPrumerCelk, color = "darkgrey", linetype = "dashed")
  
#2
str(diamonds)
levels(diamonds$cut)  

ggplot(diamonds, aes(x=cut, y=price, fill = cut)) + 
  geom_boxplot() + 
  labs(title = "Distribuce ceny diamantů podle kvality zpracování", 
  x = "Kvalita zpracování", 
  y = "Cena", 
  fill = "Zpracování")
#opravdu nam boxplot ukazuje distribuci? 

