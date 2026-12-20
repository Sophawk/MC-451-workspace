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
nrow(coded)

coded_no_slang <- coded %>%
mutate(message_target = if_else(slang_use_by_commenters == 0, message_target, NA)) %>%
mutate(no_slang = if_else(slang_use_by_commenters == 0, 1, 0)) %>%
mutate(quoting_broski = if_else(slang_use_by_commenters == 0, quoting_broski, NA)) %>%
mutate(slang_use_by_commenters = if_else(slang_use_by_commenters == 0, slang_use_by_commenters, NA))

coded <- coded %>%
  mutate(desc_length = nchar(desc)) %>%
  glimpse()

coded <- coded %>%
  mutate(desc_length = nchar(desc)) %>%
  glimpse()

write_csv(coded, "data/coded_wrangled.csv")

read_rds("data/coded_wrangled.csv") %>%
