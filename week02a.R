## -----------------------------------------------------------------------------
#| include: false
library(tidyverse)
library(here)
library(readxl)
library(umncvmstats)


## -----------------------------------------------------------------------------
amu <- read_excel(here("data", "AMU_wildlife_survey_v1.xlsx"), skip=3, na="#N/A") |>
  select(ID, Size, AntimicrobialProtocols)


## -----------------------------------------------------------------------------
skim(amu)


## -----------------------------------------------------------------------------
amu <- read_excel(here("data", "AMU_wildlife_survey_v1.xlsx"), skip=3, na="#N/A") |>
  select(ID, Size, AntimicrobialProtocols) |>
  mutate(AntimicrobialProtocols = factor(AntimicrobialProtocols),
         Size=factor(Size) |> fct_relevel(c("Small", "Medium", "Large")))


## -----------------------------------------------------------------------------
skim(amu)


## -----------------------------------------------------------------------------
# descriptive_statistics(amu)
amu |> select(-ID) |> descriptive_statistics()


## -----------------------------------------------------------------------------
amu |> select(-ID) |> descriptive_statistics(by=Size)


## -----------------------------------------------------------------------------
amu |> count(AntimicrobialProtocols)
amu |> count(Size)
amu |> count(AntimicrobialProtocols, Size)


## -----------------------------------------------------------------------------
amu |> count(AntimicrobialProtocols) |> mutate(percent=n/sum(n)*100)


## -----------------------------------------------------------------------------
amu |> count(Size, AntimicrobialProtocols) |> 
  mutate(N=sum(n), percent=n/sum(n)*100, .by=Size)


## -----------------------------------------------------------------------------
one_proportion_inference(AntimicrobialProtocols ~ 1, data=amu)
one_proportion_inference(AntimicrobialProtocols ~ Size, data=amu)


## -----------------------------------------------------------------------------
#| fig-alt: "Bar plot of the count that use (yes) or don't use (no) antimicrobial protocols."
ggplot(data=amu, mapping=aes(x=AntimicrobialProtocols)) + geom_bar()


## -----------------------------------------------------------------------------
#| fig-alt: "Stacked bar plot of the count that use (yes) or don't use (no) antimicrobial protocols, with fill color by size."
ggplot(data=amu, mapping=aes(x=AntimicrobialProtocols, fill=Size)) + geom_bar()


## -----------------------------------------------------------------------------
#| fig-alt: "Side-by-side bar plot of the count that use (yes) or don't use (no) antimicrobial protocols, with bars colored by size."
ggplot(data=amu, mapping=aes(x=AntimicrobialProtocols, fill=Size)) + geom_bars()


## -----------------------------------------------------------------------------
#| fig-alt: "Small multiples by size, of bar plots of the count that use (yes) or don't use (no) antimicrobial protocols."
ggplot(data=amu, mapping=aes(x=AntimicrobialProtocols)) + geom_bar() + facet_wrap(~Size)


## -----------------------------------------------------------------------------
#| fig-alt: "Small multiples by size, of bar plots of the count that use (yes) or don't use (no) antimicrobial protocols; with meaningful labels added."
ggplot(data=amu, mapping=aes(x=AntimicrobialProtocols, fill=Size)) + geom_bars() +
  labs(x="Facility has Protocols in Place",
       y="Facility Count",
       fill="Size of Facility",
       title="Count of Protocol Usage by Size")


## -----------------------------------------------------------------------------
p1 <- amu |> count(Size, AntimicrobialProtocols) |> 
  mutate(N=sum(n), percent=n/sum(n)*100, .by=Size)
p1


## -----------------------------------------------------------------------------
#| eval: false
# ggplot(p1) + aes(x=AntimicrobialProtocols, y=percent, fill=Size) +
#   geom_col() + facet_wrap(~Size)


## -----------------------------------------------------------------------------
#| fig-alt: "Small multiples by size, of column plots of the percent that use (yes) or don't use (no) antimicrobial protocols."
ggplot(p1) + aes(x=AntimicrobialProtocols, y=percent, fill=Size) + 
  geom_col() + facet_wrap(~Size)


## -----------------------------------------------------------------------------
#| fig-alt: "Column plot of the percent that use antimicrobial protocols, by size."
p1b <- amu |> count(Size, AntimicrobialProtocols) |> 
  mutate(N=sum(n), percent=n/sum(n)*100, .by=Size) |>
  filter(AntimicrobialProtocols=="Yes")
p1b


## -----------------------------------------------------------------------------
#| eval: false
# ggplot(p1b) + aes(x=Size, y=percent) + geom_col()


## -----------------------------------------------------------------------------
#| fig-alt: |
#|   Column plot of percent with antimicrobial protocols
#|   by size.
ggplot(p1b) + aes(x=Size, y=percent) + geom_col()


## -----------------------------------------------------------------------------
#| include: false
## This generates a simple R script with the code from this file.
knitr::purl("week02a.qmd", documentation=1)

