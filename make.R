# Research compendium
#
# Author: Jane Doe
# Date: 2026/11/30

# Run project ----


# Setup project ----
## Install packages ----
pak::local_install_deps()

## Load packages & functions ----
devtools::load_all()

dir.create(here::here("data", "wildfinder"))

dl_wildfinder_data(filename="wildfinder-ecoregions_list.csv")
dl_wildfinder_data(filename="wildfinder-ecoregions_species.csv")
dl_wildfinder_data(filename = "wildfinder-mammals_list.csv")

