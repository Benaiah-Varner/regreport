library(regreport)

model <- lm(mpg ~ wt + hp, data = mtcars)

print(reg_table(model))
print(model_fit(model))
cat(interpret_coef(model, "wt"), "\n\n")
cat(reg_summary(model), "\n\n")
cat(reg_paragraph(model), "\n\n")

labels <- c(
  mpg = "miles per gallon",
  wt = "vehicle weight",
  hp = "horsepower"
)

cat(reg_summary(
  model,
  labels = labels,
  dep_label = "miles per gallon",
  effect_unit = "miles per gallon"
), "\n\n")

plot_regression(mtcars, wt, mpg)
