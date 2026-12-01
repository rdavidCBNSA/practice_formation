#' @title dl_wildfinder_data
#' @description Une fonction qui telecharge les donnees
#' @param filename nom complet du fichier a telecharger
#' @param path nom du dossier ou on enregistre le fichier
#' @return ce qui sera affiche dans la console
#' @examples dl_wildfinder_data <- function(wildfinder-ecoregions_list.csv)
#' @export


dl_wildfinder_data <- function(filename, path = here::here("data", "wildfinder")) {

base_url <- "https://raw.githubusercontent.com/rdatatoolbox/datarepo/main/data/wildfinder/"
full_url <- paste0(base_url, filename)
dest_file <- file.path(path, filename)

utils::download.file(url = full_url, destfile = dest_file, mode = "wb")
  
  return(dest_file)
}
