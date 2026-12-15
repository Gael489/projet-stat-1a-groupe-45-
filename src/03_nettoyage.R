loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)


loto$jour_de_tirage <- stringr::str_trim(loto$jour_de_tirage, side=c("both"))

loto <- loto |>
  dplyr::select(
    -dplyr::contains("second_tirage"),
    -dplyr::contains("code_gagnant"),
    -date_de_forclusion,
    -numero_7,
    -devise,
    -`...50`
  )

aws.s3::s3write_using(
  loto,
  FUN = write.csv,
  bucket = "nom_de_ton_bucket",
  object = "loto.csv",
  row.names = FALSE
)
