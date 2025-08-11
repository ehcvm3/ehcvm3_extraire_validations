# ==============================================================================
# mise en place
# ==============================================================================

# activer l'environnement informatique virtuel du projet
renv::restore(prompt = FALSE)

# définir les chemins pertinents
proj_dir <- here::here()

# charger les fonctions
source(fs::path(proj_dir, "R", "02_rendre_rapport.R"))

# ==============================================================================
# créer le rapport et sauvegarder la base sous-jacente
# ==============================================================================

params <- list(dir_proj = proj_dir)

rendre_rapport(params = params)
