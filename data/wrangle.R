library(tidyverse)
library(janitor)
library(v2v)
coded <- read_csv("data/sample_code.csv")
glimpse(coded)
coded <- coded %>%
  clean_names()
names(coded)
coded %>%
  count(message_target)
coded %>%
  count(slang_use_by_commenters)
coded %>%
  count(quoting_broski)
coded <- coded %>%
  mutate(no_slang = 0)
coded %>%
  count(slang_use_by_commenters)
coded <- coded %>%
