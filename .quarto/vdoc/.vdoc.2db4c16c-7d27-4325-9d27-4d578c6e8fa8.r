#
#
#
#
#
#
#
#
#
#| message: false
library(tidyverse)
library(primer.data)
library(tidymodels)
library(broom)
#
#
#
#| label: plot-att-end

ggplot(trains, aes(x = treatment, y = att_end, color = treatment)) +
  geom_jitter(width = 0.2, height = 0, alpha = 0.6, size = 2.5) +
  stat_summary(fun = mean, geom = "point", color = "black", size = 4, shape = 18) +
  scale_color_manual(values = c("Control" = "#1f77b4", "Treated" = "#ff7f0e")) +
  labs(
    title = "Attitude Scores (att_end) by Treatment Group",
    subtitle = "Comparing final attitude scores between Treated and Control groups, with group means highlighted as diamonds",
    x = "Treatment Group",
    y = "Final Attitude (att_end)",
    caption = "Source: trains dataset (primer.data)"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold", size = 15, margin = margin(b = 5)),
    plot.subtitle = element_text(color = "gray30", size = 11, margin = margin(b = 15)),
    plot.caption = element_text(face = "italic", size = 8, color = "gray40", margin = margin(t = 15)),
    axis.title.x = element_text(margin = margin(t = 10)),
    axis.title.y = element_text(margin = margin(r = 10))
  )
#
#
#
glimpse(trains)
#
#
#
#
#
#
#
