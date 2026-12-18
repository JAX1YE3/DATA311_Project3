library(lme4)

training <- read.csv(file.choose())
selection <- read.csv(file.choose())

mix <- lmer(log(TT_DW_CRM) ~ log(DO_BH) + log(HT_TOT) + (1 | SPCD), data = training)
predictions <- exp(predict(mix, newdata = selection, allow.new.levels = TRUE))
mean((selection$TT_DW_CRM - predictions)^2)
