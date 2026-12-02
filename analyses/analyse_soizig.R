## Load function ----
pak::local_install_deps()
devtools::load_all()


ecoregion<-readr::read_csv(here::here ("data/wildfinder/wildfinder-ecoregions_list.csv"))
species<-readr::read_csv(here::here ("data/wildfinder/wildfinder-ecoregions_species.csv"))
Ursids<-readr::read_csv(here::here("data/wildfinder/wildfinder-mammals_list.csv")) |> 
  dplyr::filter(family=="Ursidae")
str(Ursids)

tab_all<-Ursids |> 
  dplyr::left_join(species, by = "species_id") |> 
  dplyr::left_join(ecoregion, by = "ecoregion_id")

nb_ecoregion1<-tab_all |> 
  dplyr::group_by(species_id, sci_name, ecoregion) |> 
  dplyr::group_by(species_id,sci_name) |> 
  dplyr::summarise(nombre = length(sci_name))# mais je pense que je tiens pas compte des valeurs uniques

nb_ecoregion2<-tab_all |> 
  dplyr::group_by(species_id, sci_name, ecoregion) |> 
  dplyr::group_by(species_id,sci_name) |> 
  dplyr::summarise(nombre_ecoreg = dplyr::n_distinct(ecoregion))


(count_ursid<-ggplot(nb_ecoregion2, aes(x=sci_name, y=nombre_ecoreg)) + 
  geom_col(aes(color=sci_name, fill=sci_name))+
  scale_colour_solarized('blue')+
  scale_fill_solarized('blue')+
  ylab(expression("Nombre d'écoregion"))+
  xlab("Ursid species")+
  theme_solarized(light=TRUE)
)

ggsave(count_ursid, filename=here::here("figure/count_ursid.png"),
       height=15, width=18)
