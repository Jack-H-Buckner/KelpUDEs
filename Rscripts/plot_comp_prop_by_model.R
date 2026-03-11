library(dplyr)
library(ggplot2)


plot_comp_prop_by_model <- function(df, out_path,
                                    facet_rows = c("alpha_c", "alpha_epsilon"),
                                    width = 14, height = 10, dpi = 300,
                                    base_size = 14) {
  stopifnot(is.data.frame(df))
  required <- c("tipping_flag", "comp", "model", facet_rows)
  if (!all(required %in% names(df))) {
    missing <- setdiff(required, names(df))
    stop("Missing required columns: ", paste(missing, collapse = ", "))
  }

  df <- df |>
    dplyr::mutate(
      comp = tolower(as.character(comp)),
      comp = factor(comp, levels = c("false", "true"))
    )

  df_summary <- df |>
    dplyr::group_by(across(all_of(c("tipping_flag", "model", facet_rows)))) |>
    dplyr::summarise(
      prop_true = mean(comp == "true", na.rm = TRUE),
      .groups = "drop"
    )

  facet_form <- as.formula(
    paste(paste(facet_rows, collapse = " + "), "~ model")
  )

  p <- ggplot2::ggplot(df, ggplot2::aes(x = tipping_flag, fill = comp)) +
    ggplot2::geom_bar(position = "fill") +
    ggplot2::geom_text(
      data = df_summary,
      ggplot2::aes(x = tipping_flag, y = 0.5, label = sprintf("%.3f", prop_true)),
      inherit.aes = FALSE,
      size = base_size / 3,
      fontface = "bold"
    ) +
    ggplot2::facet_grid(facet_form, labeller = ggplot2::label_both) +
    ggplot2::scale_fill_manual(values = c("false" = "steelblue", "true" = "orange"),
                               name = "comp") +
    ggplot2::scale_y_continuous(limits = c(0, 1), expand = c(0, 0)) +
    ggplot2::labs(x = "tipping_flag", y = "Proportion") +
    ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      axis.text.x = ggplot2::element_text(angle = 45, hjust = 1),
      strip.text = ggplot2::element_text(face = "bold")
    )

  ggplot2::ggsave(
    filename = out_path,
    plot = p,
    width = width,
    height = height,
    units = "in",
    dpi = dpi
  )

  return(p)
}


# --- Example usage ---
# source("Rscripts/plot_comp_prop_by_model.R")
#
# dat_model_1 <- read.csv("simulation_tests/results/simulation_diagnostics_model_1.csv")
# dat_model_2 <- read.csv("simulation_tests/results/simulation_diagnostics_model_2.csv")
# dat_model_3 <- read.csv("simulation_tests/results/simulation_diagnostics_model_3.csv")
# dat_model_4 <- read.csv("simulation_tests/results/simulation_diagnostics_model_4.csv")
#
# dat_model_1$model <- "model 1"
# dat_model_2$model <- "model 2"
# dat_model_3$model <- "model 3"
# dat_model_4$model <- "model 4"
#
# dat <- rbind(dat_model_1, dat_model_2, dat_model_3, dat_model_4)
#
# plot_comp_prop_by_model(dat,
#                         "simulation_tests/figures/comp_props_all_models_alpha_c.png",
#                         facet_rows = c("alpha_c", "alpha_epsilon"),
#                         width = 16, height = 10, base_size = 14)
#
# plot_comp_prop_by_model(dat,
#                         "simulation_tests/figures/comp_props_all_models_fe.png",
#                         facet_rows = c("fe", "alpha_epsilon"),
#                         width = 16, height = 10, base_size = 14)
