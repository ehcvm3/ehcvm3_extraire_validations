#' Perform Quarto report rendering workflow
#'
#' @description
#' Workflow:
#' - Render the report where the template is located
#' - Move the rendered report to a user-facing folder
#'
#' @importFrom fs path file_copy file_move
#' @importFrom quarto quarto_render
#'
#' @return Side-effect of rendering the report and moving it to the root
rendre_rapport <- function(
  params
) {

  # ============================================================================
  # set paths
  # ============================================================================

  # ----------------------------------------------------------------------------
  # file name without extensions
  # ----------------------------------------------------------------------------

  report_name_no_ext <- "compilation_validations"

  # ----------------------------------------------------------------------------
  # paths where rendered
  # ----------------------------------------------------------------------------

  # `inst` path
  template_inst_path <- fs::path(
    params$dir_proj, "inst", paste0(report_name_no_ext, ".qmd")
  )

  report_inst_path <- fs::path(
    params$dir_proj, "inst", paste0(report_name_no_ext, ".html")
  )

  # ----------------------------------------------------------------------------
  # paths where report moved
  # ----------------------------------------------------------------------------

  # where template should be copied
  report_dest_path <- fs::path(
    params$dir_proj, paste0(report_name_no_ext, ".html")
  )

  # ============================================================================
  # render report in situ
  # ============================================================================

  quarto::quarto_render(
    input = template_inst_path,
    execute_params = params
  )

  # ============================================================================
  # move report to user-facing report dir
  # ============================================================================

  fs::file_move(
    path = report_inst_path,
    new_path = report_dest_path
  )

}
