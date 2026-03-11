library(dplyr)
library(reshape2)
library(ggplot2)

plot_comp_prop_facets <- function(df, out_path_1, out_path_2,
                                  width = 12, height = 8, dpi = 300,
                                  base_size = 14) {
  stopifnot(is.data.frame(df))
  if (!all(c("tipping_flag", "alpha_c", "alpha_epsilon", "comp") %in% names(df))) {
    missing <- setdiff(c("tipping_flag", "alpha_c", "alpha_epsilon", "comp"), names(df))
    stop("Missing required columns: ", paste(missing, collapse = ", "))
  }
  
  # Coerce outcome and keep consistent ordering/colors
  df <- df |>
    dplyr::mutate(
      comp = tolower(as.character(comp)),
      comp = factor(comp, levels = c("false", "true"))
    )
  
  # Summary for centered label (prop true)
  df_summary <- df |>
    dplyr::group_by(tipping_flag, alpha_c, alpha_epsilon) |>
    dplyr::summarise(
      prop_true = mean(comp == "true", na.rm = TRUE),
      .groups = "drop"
    )
  
  p1 <- ggplot2::ggplot(df, ggplot2::aes(x = tipping_flag, fill = comp)) +
    ggplot2::geom_bar(position = "fill") +
    ggplot2::geom_text(
      data = df_summary,
      ggplot2::aes(x = tipping_flag, y = 0.5, label = sprintf("%.3f", prop_true)),
      inherit.aes = FALSE,
      size = base_size / 3,         # scales nicely with base_size
      fontface = "bold"
    ) +
    ggplot2::facet_grid(alpha_c ~ alpha_epsilon, labeller = ggplot2::label_both) +
    ggplot2::scale_fill_manual(values = c("false" = "steelblue", "true" = "orange"),
                               name = "comp") +
    ggplot2::scale_y_continuous(limits = c(0, 1), expand = c(0, 0)) +
    ggplot2::labs(x = "tipping_flag", y = "Proportion") +
    ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(angle = 45, hjust = 1),
      strip.text = ggplot2::element_text(face = "bold")
    )
  
  # Save with explicit size/dpi so text is readable and consistent
  ggplot2::ggsave(
    filename = out_path_1,
    plot = p1,
    width = width,
    height = height,
    units = "in",
    dpi = dpi
  )
  
  df_summary <- df |>
    dplyr::group_by(tipping_flag, fe, alpha_epsilon) |>
    dplyr::summarise(
      prop_true = mean(comp == "true", na.rm = TRUE),
      .groups = "drop"
    )
  
  p2 <- ggplot2::ggplot(df, ggplot2::aes(x = tipping_flag, fill = comp)) +
    ggplot2::geom_bar(position = "fill") +
    ggplot2::geom_text(
      data = df_summary,
      ggplot2::aes(x = tipping_flag, y = 0.5, label = sprintf("%.3f", prop_true)),
      inherit.aes = FALSE,
      size = base_size / 3,         # scales nicely with base_size
      fontface = "bold"
    ) +
    ggplot2::facet_grid(fe ~ alpha_epsilon, labeller = ggplot2::label_both) +
    ggplot2::scale_fill_manual(values = c("false" = "steelblue", "true" = "orange"),
                               name = "comp") +
    ggplot2::scale_y_continuous(limits = c(0, 1), expand = c(0, 0)) +
    ggplot2::labs(x = "tipping_flag", y = "Proportion") +
    ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(angle = 45, hjust = 1),
      strip.text = ggplot2::element_text(face = "bold")
    )
  
  # Save with explicit size/dpi so text is readable and consistent
  ggplot2::ggsave(
    filename = out_path_2,
    plot = p2,
    width = width,
    height = height,
    units = "in",
    dpi = dpi
  )
  
  return(p2)
}


dat_model_1 <- read.csv("simulation_tests/results/simulation_diagnostics_model_1.csv")
dat_model_2 <- read.csv("simulation_tests/results/simulation_diagnostics_model_2.csv")
dat_model_3 <- read.csv("simulation_tests/results/simulation_diagnostics_model_3.csv")
dat_model_4 <- read.csv("simulation_tests/results/simulation_diagnostics_model_4.csv")

plot_comp_prop_facets(dat_model_1,
                      "simulation_tests/figures/comp_props_model1.png",
                      "simulation_tests/figures/comp_props_model1_fe.png",
                      width = 14, height = 9, base_size = 16)


plot_comp_prop_facets(dat_model_2,
                      "simulation_tests/figures/comp_props_model2.png",
                      "simulation_tests/figures/comp_props_model2_fe.png",
                      width = 14, height = 9, base_size = 16)



plot_comp_prop_facets(dat_model_3,
                      "simulation_tests/figures/comp_props_model3.png",
                      "simulation_tests/figures/comp_props_model3_fe.png",
                      width = 14, height = 9, base_size = 16)


plot_comp_prop_facets(dat_model_4,
                      "simulation_tests/figures/comp_props_model4.png",
                      "simulation_tests/figures/comp_props_model4_fe.png",
                      width = 14, height = 9, base_size = 16)
