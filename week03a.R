## -----------------------------------------------------------------------------
#| include: false
library(tidyverse)
library(here)
library(readxl)
library(umncvmstats)


## -----------------------------------------------------------------------------
#| message: false
goats <- read_excel(here("data", "fishoilgoats.xlsx"), skip=13)
skim(goats)


## -----------------------------------------------------------------------------
#| message: false
goats <- read_excel(here("data", "fishoilgoats.xlsx"), skip=13) |>
  mutate(ADG = (bw6 - bw0) / 180 * 1000) |>
  mutate(trt=factor(trt))
skim(goats)


## -----------------------------------------------------------------------------
#| message: false
alb <- read_csv(here("data", "ALB_CR.csv"), skip=4, na=".")
skim(alb)


## -----------------------------------------------------------------------------
#| message: false
alb <- read_csv(here("data", "ALB_CR.csv"), skip=4, na=".") |>
  mutate(Gender=factor(Gender) |> fct_recode(Male='1', Female='2')) |>
  filter(!is.na(AC_Ratio))
skim(alb)


## -----------------------------------------------------------------------------
#| fig-width: 7
#| fig-height: 4
#| fig-alt: |
#|   Histogram of average daily gain (ADG), using default parameters.
ggplot(data=goats, mapping=aes(x=ADG)) + 
  geom_histogram()


## -----------------------------------------------------------------------------
#| fig-width: 7
#| fig-height: 4
#| fig-alt: |
#|   Histogram of average daily gain (ADG), using custom bin parameters.
ggplot(data=goats, mapping=aes(x=ADG)) + 
  geom_histogram(binwidth=10, boundary=100)


## -----------------------------------------------------------------------------
#| fig-width: 9
#| fig-height: 7
#| fig-alt: |
#|   Histogram of average daily gain (ADG), facetted by treatment group.
ggplot(data=goats, mapping=aes(x=ADG)) + 
  geom_histogram(binwidth=10, boundary=100) +
  facet_wrap(~trt)


## -----------------------------------------------------------------------------
#| fig-width: 7
#| fig-height: 4
#| fig-alt: |
#|   Histogram of albumin level, on the original scale.
ggplot(data=alb, mapping=aes(x=Albumin)) + 
  geom_histogram()


## -----------------------------------------------------------------------------
#| fig-width: 7
#| fig-height: 4
#| fig-alt: |
#|   Histogram of albumin level, on the log scale.
ggplot(data=alb, mapping=aes(x=Albumin)) + 
  geom_histogram() + 
  scale_x_log10()


## -----------------------------------------------------------------------------
goats |> summarize(n=n(), 
                   mean_ADG=mean(ADG),
                   median_ADG=median(ADG))


## -----------------------------------------------------------------------------
goats |> summarize(n=n(),
                   mean_ADG=mean(ADG),
                   median_ADG=median(ADG),
                   .by=trt)


## -----------------------------------------------------------------------------
alb |> summarize(n=n(), meanAlb=mean(Albumin),
                 medAlb=median(Albumin), 
                 .by=Gender)


## -----------------------------------------------------------------------------
goats |> summarize(sd=sd(ADG), 
                   IQR=IQR(ADG),
                   q1=quantile(ADG, 0.25),
                   q3=quantile(ADG, 0.75),
                   min=min(ADG),
                   max=max(ADG))


## -----------------------------------------------------------------------------
alb |> summarize(sd=sd(Albumin), 
                 IQR=IQR(Albumin),
                 q1=quantile(Albumin, 0.25),
                 q3=quantile(Albumin, 0.75),
                 min=min(Albumin),
                 max=max(Albumin))


## -----------------------------------------------------------------------------
#| fig-width: 7
#| fig-height: 4
#| fig-alt: |
#|   Boxplot of average daily gain (ADG) by treatment group.
ggplot(data=goats, mapping=aes(x=trt, y=ADG)) +
  geom_boxplot()


## -----------------------------------------------------------------------------
#| fig-alt: |
#|   Boxplots of albumin by gender, on the original scale and on the log scale.
ggplot(data=alb, mapping=aes(x=Gender, y=Albumin)) +
  geom_boxplot()
ggplot(data=alb, mapping=aes(x=Gender, y=Albumin)) +
  geom_boxplot() +
  scale_y_log10()


## -----------------------------------------------------------------------------
#| fig-alt: |
#|   Boxplot of average daily gain (ADG) by treatment group, 
#|   with beeswarmed points.
ggplot(data=goats, mapping=aes(x=trt, y=ADG)) +
  geom_boxplot(outlier.shape=NA) +
  geom_beeswarm()


## -----------------------------------------------------------------------------
#| fig-width: 7
#| fig-height: 3
#| fig-alt: |
#|   Boxplot of average daily gain (ADG) by treatment group, 
#|   with beeswarmed points, and rotated.
ggplot(data=goats, mapping=aes(x=trt, y=ADG)) +
  geom_boxplot(outlier.shape=NA) +
  geom_beeswarm(pch=21, fill="white", spacing=3) +
  coord_flip()


## -----------------------------------------------------------------------------
#| include: false
## This generates a simple R script with the code from this file.
knitr::purl("week03a.qmd", documentation=1)

