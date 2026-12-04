####hlavička zadání
# Datová sada obsahuje anonymizované individuální záznamy o rodičkách a průběhu porodu v České republice. Zaměřuje se na základní charakteristiky rodičky (např. věk, parita, vzdělání, prenatální péče), na průběh porodu a jeho způsob (vaginální porod, císařský řez včetně typů), na výskyt komplikací a použité postupy či léky při porodu. 
# 
# Zdroj dat
# https://www.nzip.cz/data/2591-rodicky-cesko-otevrena-dataA
# pro označní textu a předevední na poznámky zmáčkni Crtl shift c

#toto před odvzdáním taky označ jako poznámku, jinak to nebude fachat, ne každý má tak krásnou cestu k imput datům jako ty
#setwd("/home/filip/Dokumenty/kurz_R_2026/zaverecny_projekt/")


# načti si balíčky
library(readr)
#Import dat
Otevrena_data_NR_12_16_rodicky_cesko <- read_csv("Otevrena-data-NR-12-16-rodicky-cesko.csv")

## info k datovému souboru
# #Atributy datové sady
# Název	Datový typ	Název sloupce	Popis	Možné hodnoty
# Rok porodu	int	rok_porodu	Kalendářní rok, ve kterém proběhl porod	Více
# Typ poskytovatele zdravotních služeb	int	typ_pzs	Typ poskytovatele zdravotních služeb	Více
# Kraj bydliště	text	kraj_bydliste	Kraj bydliště matky	Více
# Věk matky	int	vek_matky	Kód věku matky při porodu vycházející z číselníku věkových skupin	Více
# Rodinný stav	int	rodinny_stav	Rodinný stav matky	Více
# Vzdělání	int	vzdelani	Nejvyšší dokončené vzdělání matky	Více
# Parita	int	parita	Parita – počet předchozích těhotenství ukončených porodem	Více
# Předchozí SC	bool	predchozi_sc	Informace, zda žena již v minulosti prodělala císařský řez	Více
# Gestační stáří	int	gestacni_stari	Gestační stáří plodu při narození	Více
# Začátek prenatální péče	int	zacatek_prenatalni_pece	Týden těhotenství, ve kterém žena začala navštěvovat poradnu pro těhotné. Data dostupná do 03/2025.	Více
# Počet prenatálních kontrol	int	pocet_prenatalnich_kontrol	Počet kontrol, které žena v rámci poradny pro těhotné prodělala. . Data dostupná do konce března 2025.	Více
# Screening UZV 10-13 týden	int	screening_UZV_10_13	Informace, zda u těhotné byl proveden screening v 10.–13. týdnu těhotenství Data dostupná od roku 2016 do konce března 2025.	Více
# Screening UZV 18-22 týden	int	screening_UZV_18_22	Informace, zda u těhotné byl proveden screening v 18.–22. týdnu těhotenství Data dostupná od roku 2016 do konce března 2025.	Více
# Screening UZV 27-32 týden	int	screening_UZV_27_32	Informace, zda u těhotné byl proveden screening v 27.–32. týdnu těhotenství Data dostupná od roku 2016 do konce března 2025.	Více
# Komplikace těhotenský diabetes	bool	komplikace_teh_diabetes	Diabetes u těhotné	Více
# Komplikace těhotenská hrozící předčasný porod	bool	komplikace_teh_hrozicipredcasporod	Závažné komplikace těhotenství a porodu – hrozící předčasný porod	Více
# Komplikace těhotenská krvácení	int	komplikace_teh_krvaceni	Závažné komplikace těhotenství a porodu – krvácení v těhotenství Data dostupná od roku 2016.	Více
# Komplikace těhotenská placenta	bool	komplikace_teh_placenta	Závažné komplikace těhotenství a porodu – placenta praevia, předčasné odloučení placenty, jiná porucha placentárního lůžka	Více
# Komplikace těhotenská kardio hypertenze	bool	komplikace_teh_hypertenze	Závažné komplikace těhotenství a porodu – hypertenze v těhotenství, od 1.4.2025 jako hypertenze gestační.	Více
# Komplikace těhotenská preeklampsie	bool	komplikace_teh_preeklampsie	Závažné komplikace těhotenství a porodu – preeklampsie. Data dostupná do 03/2025.	Více
# Komplikace těhotenská eklampsie	bool	komplikace_teh_eklampsie	Závažné komplikace těhotenství a porodu – eklampsie. Data dostupná do 03/2025.	Více
# Komplikace těhotenství a porodu - poruchy růstu plodu	bool	komplikace_teh_poruchy_rustu	Závažné komplikace těhotenství a porodu – poruchy růstu plodu, do 03/2025 IUGR (intrauterinní růstová restrikce), od 1.4.2025 malý plod (SGA/FGR).	Více
# Komplikace porodní dystokie	bool	komplikace_por_dystokie	Komplikace za porodu – dystokie ramének	Více
# Komplikace porodní epiziotomie	bool	poraneni_epiziotomie	Komplikace za porodu – epiziotomie (preventivní nástřih hráze)	Více
# Poranění za porodu	bool	poraneni	Poranění za porodu; do 03/2025 poranění čípku/hrdla nebo pochvy nebo hráze I.-IV. stupně, od 04/2025 poranění pochvy nebo hrdla dělohy nebo hráze I.-IV. stupně. Data dostupná od roku 2016.	Více
# poraneni_hraze_I_II	bool	poraneni_hraze_I_II	Komplikace za porodu – spontánní poranění hráze I. a II. stupně Data dostupná od roku 2016.	Více
# poraneni_hraze_III_IV	bool	poraneni_hraze_III_IV	Komplikace za porodu – spontánní poranění hráze III. a IV. stupně. Data dostupná od roku 2016.	Více
# Komplikace porodní ruptura	bool	poraneni_ruptura	Komplikace za porodu – ruptura dělohy	Více
# Komplikace porodní hysterektomie	bool	komplikace_por_hysterektomie	Komplikace za porodu – chirurgické odstranění dělohy do 48 hodin po porodu	Více
# Komplikace porodní výhřez	bool	komplikace_por_vyhrez	Komplikace za porodu – výhřez pupečníku	Více
# Komplikace porodní ztráta krve	bool	komplikace_por_ztratakrve	Komplikace za porodu – ztráta více než 500 ml krve	Více
# Robson	text	robson	Typologie porodů dle Robsona Data dostupná od roku 2021.	Více
# Způsob porodu	int	zpusob_porodu	Způsob porodu	Více
# Ukončení císařský řez	int	ukonceni_cisarsky_rez	Typ císařského řezu podle naléhavosti a načasování	Více
# Anestezie SC	int	anestezie_SC	Typ anestezie při císařském řezu	Více
# Léky uterotonika	bool	leky_uterotonika	Léky za porodu – oxytocin. Parametr dostupný od 1.4.2025.	Více
# Léky epidural	int	leky_epidural	Léky za porodu – epidurální analgezie Dostupná data od roku 2016.	Více
# Léky antibiotika	bool	leky_antibiotika	Léky za porodu – antibiotika	Více
# Délka hospitalizace	int	delka_hospitalizace	Délka hospitalizace matky od porodu do propuštění	Více
# Kombinovaný screening v 1. trimestru	int	screening_kombinovany	Informace, zda u těhotné byl proveden kombinovaný screening v 1. trimestru (11.–13. tt). Data dostupná od 1.4.2025.	Více
# Podrobné hodnocení morfologie plodu ve 2. trimestru	int	screening_morfologie	Informace, zda u těhotné bylo provedeno podrobné hodnocení morfologie plodu ve 2. trimestru (20.–22. tt). Data dostupná od 1.4.2025.	Více
# komplikace_teh_abrupce_placenty	bool	komplikace_teh_abrupce_placenty	Závažné komplikace těhotenství a porodu – abrupce placenty, v datech do konce března 2025 jako Závažné komplikace těhotenství a porodu – předčasné odloučení.	Více
# poruchy_placentace_nizce_nasedajici_placenta	bool	poruchy_placentace_nizce_nasedajici_placenta	Poruchy placentace – nízce nasedající placenta (placenta previa minor). Data dostupná od 04/2025.	Více
# poruchy_placentace_vcestne_cevy	bool	poruchy_placentace_vcestne_cevy	Poruchy placentace – vcestné cévy (vasa previa). Data dostupná od 04/2025.	Více
# poruchy_placentace_vcestna_placenta	bool	poruchy_placentace_vcestna_placenta	Poruchy placentace – vcestná placenta (placenta praevia major). Do konce března 2025 jako Závažné komplikace těhotenství a porodu – placenta praevia.	Více
# poruchy_placentace_PAS	bool	poruchy_placentace_PAS	PAS (placenta acrreta spectrum disorders). Data dostupná od 04/2025.	Více
# Komplikace intrahepatální cholestáza v těhotenství	bool	komplikace_teh_cholestaza	intrahepatální cholestáza v těhotenství. Data dostupná od 04/2025.	Více
# Indukce porodu	bool	indukce	Indukce porodu. Data dostupná od r. 2016.	Více
# Metoda indukce	text	indukce_metoda	Metoda indukce/preindukce vaginálního porodu. Data dostupná od 04/2025.	Více
# Komplikace za porodu - eklampsie	bool	komplikace_por_eklampsie	Komplikace za porodu – eklampsie. Data dostupná od 04/2025.	Více
# Léky oxytocin	bool	leky_oxytocin	Léky za porodu – oxytocin. Parametr dostupný od 1.4.2025.	Více
# Doprovod u porodu	int	doprovod	Doprovod u porodu. Data dostupná od 04/2025.	Více
# Porod vedl	int	porod_vedl	kdo vedl porod. Data dostupná do 03/2025.	Více
# Asistence u porodu	int	asistence	asistence u porodu. Data dostupná od 04/2025.	Více
# Četnost těhotenství	int	cetnost_tehotenstvi	Četnost těhotenství	Více
# Léky analgetika	bool	leky_analgetika	Analgetika za porodu. Do 03/2025 jako analgetika (opiáty) nebo analgetika (ostatní), od 04/2025 jako analgezie při vag. porodu – farmakologická.	

# k tomuhle všemu tam najdeš data
names(Otevrena_data_NR_12_16_rodicky_cesko)

############################
# úkol N1
#1) Kolik rodiček, u kterých byla diagnostikována porucha vcestné placenty, utrpělo při porodu komplikaci v podobě abrupce placenty,  ztrátu krve více než 500 ml a nakonec jim byla provedena porodní hysterektomie? A v jakých letech byly tyto porody provedeny?

# takže N1a rodičky s - diagnostikována porucha vcestné placenty
# ještě to chce tenhle balíček
library(dplyr)

# nejdří jen ty co měly "diagnostikována porucha vcestné placenty"
N1a_data_rodiček <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  filter(
    poruchy_placentace_vcestna_placenta == 1
  )

# N1b - rodičky N1a a taky utrpěly při porodu komplikaci v podobě abrupce placenty
N1b_data_rodiček <- N1a_data_rodiček %>% filter( komplikace_teh_abrupce_placenty == 1 )


#N1C =  N1b + a taky co ještě  měly ztrátu krve více než 500 ml
N1C <- N1b_data_rodiček  %>% filter(komplikace_por_ztratakrve ==1)

# N1D = N1C + a ještě k byla provedena porodní hysterektomie
N1D <- N1C %>% filter(komplikace_por_hysterektomie==1)

# bylo  to celkem porodů:
nrow(N1D)

# a ted kolik jich bylo a v jakých letech byly tyto porody provedeny?
# a zde je odpověď
N1D  %>% count(rok_porodu)

################################
# otázka 2 - Jaký je medián kategorie všech rodiček rodících císařským řezem pro délku hospitalizace?
# nejdříve ty co rodily císařským řezem
N2_cisar <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  filter(
    zpusob_porodu == 2
  )
# a ted ten medián 
median_delky_hospitelizace <- median(N2_cisar$delka_hospitalizace,  na.rm = TRUE)
# odpověď na otázku N2: takže mědian je:
paste(median_delky_hospitelizace, "dní")

#######################
# otázka 3  Jaká je nejčastější kombinace rodinného stavu a vzdělání? Např.: nejvíce dětí se narodilo vdovám se základním vzděláním.

#anotace_dat_o_text_rodiny_stav_a_vzdelani 
N3_anotovanaDataOvdelani_a_RODINNY_stav <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  mutate(
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "1", "svobodná žena"),
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "2", "vdaná žena"),
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "3", "rozvedená žena"),
    rodinny_stav = replace(rodinny_stav, rodinny_stav == "4", "vdova"),
    vzdelani = replace(vzdelani, vzdelani == "1", "základní i neukončené"),
    vzdelani = replace(vzdelani, vzdelani == "2", "střední škola bez maturity"),
    vzdelani = replace(vzdelani, vzdelani == "3", "střední škola s maturitou"),
    vzdelani = replace(vzdelani, vzdelani == "4", "vysokoškolské vzdělání")
  )

# kontrola
N3_anotovanaDataOvdelani_a_RODINNY_stav %>% count(rodinny_stav)
N3_anotovanaDataOvdelani_a_RODINNY_stav %>% count(vzdelani)


pocty_N3 <-N3_anotovanaDataOvdelani_a_RODINNY_stav  %>%  count(rodinny_stav, vzdelani)

#výsledek N3
max_pocty<-pocty_N3 %>% slice_max(n, n = 1)
#výsledek N3
paste("Nejvíce dětí se narodilo kategorii:", max_pocty$rodinny_stav, " se vzděláním:", max_pocty$vzdelani)

#############################
#otázka N4 Jaký je rozdíl v počtu narozených dětí mezi roky s nejvyšším a nejnižším počtem porodů?

# nejdříve si nahodíme kolik bylo porodů za každý rok
pocty_podle_roku <- Otevrena_data_NR_12_16_rodicky_cesko %>% 
  count(rok_porodu, name = "pocet_porodu");pocty_podle_roku

# a ted v jakém roce se nejvíce rodilo
rok_s_nejvice_porody <-pocty_podle_roku %>% 
  slice_max(pocet_porodu, n = 1)

# a ted zase kdy nejníň
rok_s_nejmene_porody <- pocty_podle_roku %>% 
  slice_min(pocet_porodu, n = 1)

# a ted jaký to je rozdíl
#odpověd na otázku 4
rok_s_nejvice_porody$pocet_porodu - rok_s_nejmene_porody$pocet_porodu
