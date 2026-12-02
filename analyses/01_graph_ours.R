# Import data
ecoregions_list <- readr::read_csv(here::here("data/wildfinder/wildfinder-ecoregions_list.csv"))
ecoregions_species <- readr::read_csv(here::here("data/wildfinder/wildfinder-ecoregions_species.csv"))
mammals_list <- readr::read_csv(here::here("data/wildfinder/wildfinder-mammals_list.csv"))

# Select rows with "Ursidae" in mammals_list
ursidae_rows <- which(mammals_list$family == "Ursidae")
df_ursidae <- mammals_list[ursidae_rows, ]
# df_ursidae

# Merge based on species_id using left join
merged_ursidae_eco_spe <- merge(df_ursidae, ecoregions_species, by = c("species_id"), all.x = TRUE)
# merged_ursidae_eco_spe

# Merge based on species_id using left join
merged_ursidae_eco_spe_list <- merge(merged_ursidae_eco_spe, ecoregions_list, by = c("ecoregion_id"), all.x = TRUE)
# merged_ursidae_eco_spe_list

# Une ligne par espèce et nom scientifique
tableau <- unique(merged_ursidae_eco_spe_list[c("species_id", "sci_name")])

# Nombre d'ecoregion_id distincts pour chaque espèce
comptages <- aggregate(
  list(nb_ecoregions = merged_ursidae_eco_spe_list$ecoregion_id),
  by = list(species_id = merged_ursidae_eco_spe_list$species_id),
  FUN = function(x) length(unique(x))
)

# Ajouter le comptage et conserver l'ordre demandé
tableau <- merge(tableau, comptages, by = "species_id", all.x = TRUE, sort = FALSE)
tableau <- tableau[c("species_id", "sci_name", "nb_ecoregions")]
tableau <- tableau[order(tableau$nb_ecoregions, decreasing = TRUE), ]
tableau

# Graphique
par(mar = c(10, 4, 4, 2))
barplot(
  height = tableau$nb_ecoregions,
  names.arg = tableau$sci_name,
#  xlab = "Espèce",
  ylab = "Nombre d'écorégions",
  las = 2,
)

tableau$nb_ecoregion <- forcats::fct_infreq(tableau$nb_ecoregion)

ggplot(tableau, aes(x=reorder(tableau$sci_name, -tableau$nb_ecoregion), y=tableau$nb_ecoregion)) + 
  geom_col(aes(color=sci_name, fill=sci_name))+
  scale_colour_solarized('blue')+
  scale_fill_solarized('blue')+
  ylab(expression("Nombre d'écoregion"))+
  xlab("Ursid species")+
  theme_classic()+
  theme(axis.line = element_line(linewidth = 1), 
        axis.text.x = element_text(size=16, angle = 45, hjust = 1), 
        axis.text.y = element_text(size=16), axis.title.y =element_text(size=15),
        axis.title.x =element_text(size=16),legend.position='none',
        strip.text = element_text(size = 16))

