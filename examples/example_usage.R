library(regreport)

model <- lm(mpg ~ wt + hp, data = mtcars)

labels <- c(
  mpg = "miles per gallon",
  wt = "vehicle weight",
  hp = "horsepower"
)

reg_table(model, labels = labels)
model_fit(model)
cat(reg_summary(model, labels = labels, dep_label = "miles per gallon"))
cat("\n\n")
cat(reg_paragraph(model, labels = labels, dep_label = "miles per gallon"))

plot_regression(
  data = mtcars,
  x = wt,
  y = mpg,
  x_label = "Vehicle weight",
  y_label = "Miles per gallon"
)
